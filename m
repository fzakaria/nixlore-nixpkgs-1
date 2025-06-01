From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update numinit's keys
Date: Sun, 01 Jun 2025 02:22:43 +0000
Message-ID: <412810.patch.48746c5692e8@nixpkgs.nixlore.dev>
In-Reply-To: <412810@nixpkgs.nixlore.dev>
References: <412810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412810/commits/48746c5692e8a3f3eb5d130296bed89a1011ba7c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding another key that travels with me instead of staying put.
Touch authentication is enabled on both keys.

The fingerprint is: C48F 475F 30A9 B192 3213  D5D5 C6E2 4809 77B2 F2F4

This commit is signed by the new key, which is signed by my main key,
which is already listed:

New:  https://keyserver.ubuntu.com/pks/lookup?op=vindex&search=0xc6e2480977b2f2f4
Main: https://keyserver.ubuntu.com/pks/lookup?op=vindex&search=0x5c3eb94d198f1491
---
 maintainers/maintainer-list.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6f36850b0e60..6568e2fa915a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18094,8 +18094,10 @@
     github = "numinit";
     githubId = 369111;
     keys = [
-      # >=2025
+      # >=2025, stays in one place
       { fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491"; }
+      # >=2025, travels with me
+      { fingerprint = "C48F 475F 30A9 B192 3213  D5D5 C6E2 4809 77B2 F2F4"; }
       # <=2024
       { fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF"; }
     ];
