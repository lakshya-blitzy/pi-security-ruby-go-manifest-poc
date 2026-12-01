# PI Security Ruby/Go Manifest POC

QA-only experiment to compare dependency advisory detection across Ruby and Go.

## Important
- Ruby pins are intentionally old candidate versions for scanner calibration, not a verified CVE inventory.
- Go module versions are candidate historical versions; validate that module resolution succeeds before scanning.
- `Gemfile.lock` and `go.sum` are not fabricated. Generate them with the package managers in a controlled environment with registry access, then commit them.
- Do not install application dependencies, run application code, or deploy these fixtures.
- No finding count is guaranteed.

## Ruby
Run `sh ruby/generate-lockfile.sh` from the `ruby` directory in a controlled environment, then commit `Gemfile.lock`.

## Go
Run `sh go/generate-lockfile.sh` from the `go` directory in a controlled environment, then commit `go.sum`.

## Scan
Scan the repository after both lockfiles are committed. Record advisory records, unique CVE IDs, remediation groups, scan duration, and analyzer errors separately for Ruby and Go.
