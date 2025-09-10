# @summary A _safe_ version of the `role` structured fact, if it exists
#
# The conversion process replaces any `::` with `/` so that we can form paths in hiera
Facter.add(:safe_role) do
  setcode do
    role = Facter.value(:role)
    if role
      role.gsub(/::/, '/')
    end
  end
end
