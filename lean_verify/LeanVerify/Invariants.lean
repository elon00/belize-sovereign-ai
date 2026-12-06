import LeanVerify.Transitions
namespace LeanVerify
def belize_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= belize_sovereign_aiQuotaCap
end LeanVerify
