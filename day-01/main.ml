let read_numbers filename =
  In_channel.with_open_text filename In_channel.input_lines
  |> List.map int_of_string

let get_frequency numbers =
  let freq = Hashtbl.create 64 in
  List.iter
    (fun x ->
      let current = Option.value (Hashtbl.find_opt freq x) ~default:0 in
      Hashtbl.replace freq x (current + 1))
    numbers;
  freq

let sorted_ids_by_freq freq =
  Hashtbl.to_seq freq |> List.of_seq
  |> List.sort (fun (_, a) (_, b) -> Int.compare a b)
  |> List.map fst

let product_of_first_three numbers =
  List.take 3 numbers |> List.fold_left (fun acc x -> acc * x) 1

let () =
  let increasing_ids =
    read_numbers "day-01/input.txt" |> get_frequency |> sorted_ids_by_freq
  in
  let part_one = product_of_first_three (List.rev increasing_ids) in
  let part_two = product_of_first_three increasing_ids in
  Printf.printf "%d\n%d\n" part_one part_two
