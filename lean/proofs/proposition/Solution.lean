-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.AdjacencyProduct.WindmillClassification

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro d t hd ht
  exact D5.S3.Combinatorics.Graph.AdjacencyProduct.WindmillClassification.result d t hd ht
