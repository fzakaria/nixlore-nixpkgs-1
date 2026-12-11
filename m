From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librelp: librelp: memory leak in openssl tls backend allows remote denial of service via repeated connections to a relp tls listener
Date: Fri, 11 Dec 2026 16:06:06 +0000
Message-ID: <600880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600880
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3970)

## [CVE-2026-146710](https://tracker.security.nixos.org/suggestions/by-id/91911) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146710))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Librelp: librelp: memory leak in openssl tls backend allows remote denial of service via repeated connections to a relp tls listener**
This flaw entry was automatically created by SACI, an agentic triage system using AI. You should REVIEW all the information carefully and edit as necessary BEFORE creating trackers or making it public. You can find the investigation notes in the internal comments section.

### References

- [RHBZ#2595519](https://bugzilla.redhat.com/show_bug.cgi?id=2595519) (`x_refsource_REDHAT`, `issue-tracking`)
- https://access.redhat.com/security/cve/CVE-2026-146710 (`vdb-entry`, `x_refsource_REDHAT`)

## Affected packages

- `librelp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librelp+in%3Atitle))
  - 1.12.0@master
  - 1.12.0@release-26.05
  - 1.12.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600880
