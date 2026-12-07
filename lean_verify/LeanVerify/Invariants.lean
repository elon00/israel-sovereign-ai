import LeanVerify.Transitions
namespace LeanVerify
def israel_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= israel_sovereign_aiQuotaCap
end LeanVerify
