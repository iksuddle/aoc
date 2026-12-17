let get_program filename =
  match In_channel.with_open_text filename In_channel.input_line with
  | Some program -> program
  | None -> failwith ("empty input file" ^ filename)

let color_to_position = function
  | 'r' -> 0
  | 'o' -> 1
  | 'y' -> 2
  | 'g' -> 3
  | 'b' -> 4
  | 'v' -> 5
  | _ -> invalid_arg "unexpected input"

let get_program_length input =
  let score, _ =
    String.fold_left
      (fun (score, current_position) c ->
        let position = color_to_position c in
        let distance = ((position - current_position + 5) mod 6) + 1 in
        (score + distance, position))
      (0, 0) input
  in
  score

let count_instructions instructions =
  let freq = Hashtbl.create 6 in
  String.iter
    (fun c ->
      let current = Hashtbl.find_opt freq c |> Option.value ~default:0 in
      Hashtbl.replace freq c (current + 1))
    instructions;
  freq

let optimize_program program =
  let freq = count_instructions program in
  let buffer = Buffer.create (String.length program) in
  let process_char c =
    match Hashtbl.find_opt freq c with
    | Some count -> Buffer.add_string buffer (String.make count c)
    | None -> ()
  in
  List.iter process_char [ 'r'; 'v'; 'b'; 'g'; 'y'; 'o' ];
  Buffer.contents buffer

let () =
  let program = get_program "day-02/input.txt" in
  let part_one = get_program_length program in
  let part_two = get_program_length (optimize_program program) in
  Printf.printf "%d\n%d\n" part_one part_two
