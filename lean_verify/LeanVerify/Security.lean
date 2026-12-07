import LeanVerify.Invariants
namespace LeanVerify
theorem israel_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : israel_sovereign_aiExecute st n c sig = none := by
  simp [israel_sovereign_aiExecute, hP]

theorem israel_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    israel_sovereign_aiExecute st n c false = none := by
  simp [israel_sovereign_aiExecute]

theorem israel_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : israel_sovereign_aiExecute st n c sig = none := by
  unfold israel_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
