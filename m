From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.40-36 -> 2.40-66
Date: Thu, 23 Jan 2025 20:25:29 +0000
Message-ID: <376209.patch.ca851b6f124c@nixpkgs.nixlore.dev>
In-Reply-To: <376209@nixpkgs.nixlore.dev>
References: <376209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376209/commits/ca851b6f124ce5aabee2653afeeb31389245c608
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-0395 / GLIBC-SA-2025-0001
https://sourceware.org/git/?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2025-0001;h=45f8b8f181fa024611452518ca0147ede1b88c47;hb=d9dcfe766eb9adcf9b1143112b569ac34ea9a9e6
https://www.openwall.com/lists/oss-security/2025/01/22/4
---
 .../libraries/glibc/2.40-master.patch         | 21091 ++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |     6 +-
 2 files changed, 21094 insertions(+), 3 deletions(-)

[nixlore: this patch is 609219 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.40-master.patch b/pkgs/development/libraries/glibc/2.40-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ca851b6f124ce5aabee2653afeeb31389245c608.patch
