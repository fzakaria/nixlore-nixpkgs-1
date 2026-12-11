From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: djvulibre: security issues =< 3.5.30.1
Date: Fri, 11 Dec 2026 13:21:36 +0000
Message-ID: <600796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600796
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3937)

## [CVE-2026-146832](https://tracker.security.nixos.org/suggestions/by-id/88001) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146832))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**DjVuLibre through 3.5.30.1 Infinite Loop via GURL::beautify_path**
DjVuLibre through 3.5.30.1 contains an infinite loop vulnerability in GURL::beautify_path() in libdjvu/GURL.cpp that allows attackers to cause denial of service via crafted paths. Attackers can supply a DjVu file whose NDIR chunk contains repeated "../" components, hanging ddjvuapi-based viewers and thumbnailers at 100% CPU when opened.

### References

- https://sourceforge.net/p/djvu/bugs/373/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/GURL.cpp (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/5099075399386c6878e29cc925003ca9c963d4ad/ (`patch`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Infinite Loop via GURL::beautify_path](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-infinite-loop-via-gurl-beautify-path) (`third-party-advisory`)

## [CVE-2026-149826](https://tracker.security.nixos.org/suggestions/by-id/91346) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149826))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**DjVuLibre through 3.5.30.1 Excessive Memory Allocation via JPEGDecoder::decode**
DjVuLibre through 3.5.30.1 contains a memory allocation with excessive size vulnerability in JPEGDecoder::decode() that allows attackers to exhaust memory by supplying JPEG chunks with oversized declared dimensions. Attackers can supply a crafted DjVu file under one kilobyte declaring a 32767 x 32767 BGjp or FGjp JPEG to force roughly 6 GB allocation, causing denial of service.

### References

- https://sourceforge.net/p/djvu/bugs/377/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/ByteStream.cpp#l885 (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/JPEGDecoder.cpp#l172 (`technical-description`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Excessive Memory Allocation via JPEGDecoder::decode](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-excessive-memory-allocation-via-jpegdecoder-decode) (`third-party-advisory`)

## [CVE-2026-149827](https://tracker.security.nixos.org/suggestions/by-id/91716) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149827))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**DjVuLibre through 3.5.30.1 Excessive Memory Allocation via IW44 Tertiary Header**
DjVuLibre through 3.5.30.1 contains a memory allocation with excessive size vulnerability in the IW44 wavelet decoder in libdjvu/IW44Image.cpp that trusts unchecked image dimensions. Attackers can supply a crafted 130-byte DjVu file with oversized width and height in BG44, FG44, BM44 or PM44 chunks to force hundreds of megabytes of heap allocation, causing denial of service.

### References

- https://sourceforge.net/p/djvu/bugs/375/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/IW44Image.cpp#l593 (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/IW44Image.cpp#l1316 (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/IW44Image.cpp#l1752 (`technical-description`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Excessive Memory Allocation via IW44 Tertiary Header](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-excessive-memory-allocation-via-iw44-tertiary-header) (`third-party-advisory`)

## [CVE-2026-149829](https://tracker.security.nixos.org/suggestions/by-id/91757) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149829))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**DjVuLibre through 3.5.30.1 Path Traversal via Indirect Document Component IDs**
DjVuLibre through 3.5.30.1 contains a path traversal vulnerability that allows attackers to read local files by supplying crafted DIRM component ids in indirect multi-file documents. Attackers can use absolute paths or ../ sequences with a decoy basename to make djvm, ddjvu, or djvmcvt read files, with djvmcvt -b embedding their contents in output.

### References

- https://sourceforge.net/p/djvu/bugs/374/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/GURL.cpp#l1199 (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/DjVmDir.cpp#l313 (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/DjVmDoc.cpp#l525 (`technical-description`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/DjVuDocument.cpp#l1521 (`technical-description`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Path Traversal via Indirect Document Component IDs](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-path-traversal-via-indirect-document-component-ids) (`third-party-advisory`)

## [CVE-2026-149828](https://tracker.security.nixos.org/suggestions/by-id/91798) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-149828))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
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

**DjVuLibre through 3.5.30.1 Memory Exhaustion via DjVuTXT::Zone::decode**
DjVuLibre through 3.5.30.1 contains an allocation of resources without limits vulnerability in DjVuTXT::Zone::decode() that allows attackers to exhaust memory via unbounded hidden-text zone child counts. Attackers can supply a small crafted DjVu file whose BZZ-compressed TXTz chunk declares huge child counts, forcing about 1.5 GiB of heap allocation in djvused, ddjvu, or text-extraction services and causing denial of service.

### References

- https://sourceforge.net/p/djvu/bugs/376/ (`issue-tracking`)
- https://sourceforge.net/p/djvu/djvulibre-git/ci/release.3.5.30.1/tree/libdjvu/DjVuText.cpp#l286 (`technical-description`)
- [VulnCheck Advisory: DjVuLibre through 3.5.30.1 Memory Exhaustion via DjVuTXT::Zone::decode](https://www.vulncheck.com/advisories/djvulibre-through-3.5.30.1-memory-exhaustion-via-djvutxt-zone-decode) (`third-party-advisory`)

## Affected packages

- `djvulibre` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+djvulibre+in%3Atitle))
  - 3.5.30@master
  - 3.5.29@release-26.05
  - 3.5.30@release-26.11

## Affected package maintainers

@Anton-Latukha

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600796
