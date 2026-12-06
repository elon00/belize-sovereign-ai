import LeanVerify.Invariants
namespace LeanVerify
theorem belize_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : belize_sovereign_aiExecute st n c sig = none := by
  simp [belize_sovereign_aiExecute, hP]

theorem belize_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    belize_sovereign_aiExecute st n c false = none := by
  simp [belize_sovereign_aiExecute]

theorem belize_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : belize_sovereign_aiExecute st n c sig = none := by
  unfold belize_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
