From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multica 0.4.10 through 0.14.3 SSRF via ConnectVCS instance_url
Date: Fri, 11 Dec 2026 16:04:53 +0000
Message-ID: <600865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600865
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3955)

## [CVE-2026-149510](https://tracker.security.nixos.org/suggestions/by-id/91561) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149510))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Multica 0.4.10 through 0.14.3 SSRF via ConnectVCS instance_url**
Multica 0.4.10 through 0.14.3 contains a server-side request forgery vulnerability that allows workspace owners or admins to send server requests to internal hosts by supplying an arbitrary instance_url to the ConnectVCS handler. Attackers can target loopback, private, or cloud metadata addresses through GitLab and Forgejo token validation and use differing error responses to map reachable internal hosts and ports.

### References

- https://github.com/multica-ai/multica (`product`)
- [GitHub Issue #9439](https://github.com/multica-ai/multica/issues/9439) (`issue-tracking`)
- [VulnCheck Advisory: Multica 0.4.10 through 0.14.3 SSRF via ConnectVCS instance_url](https://www.vulncheck.com/advisories/multica-0.4.10-through-0.14.3-ssrf-via-connectvcs-instance-url) (`third-party-advisory`)
- https://github.com/multica-ai/multica/blob/5258ad93a0001852ce81596c5bafcce2adaec56f/server/internal/handler/vcs.go#L160-L197 (`technical-description`)

## Affected packages

- `multica-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+multica-cli+in%3Atitle))
  - 0.7.1@master
  - 0.3.2@release-26.05
  - 0.7.1@release-26.11

## Affected package maintainers

@AkosSeres

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600865
