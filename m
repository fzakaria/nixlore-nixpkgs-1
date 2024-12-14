From: "test" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] fix
Date: Sat, 14 Dec 2024 17:34:14 +0000
Message-ID: <365221.patch.d9bf3cff51a8@nixpkgs.nixlore.dev>
In-Reply-To: <365221@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221/commits/d9bf3cff51a89547985e9b03bd9c2c111d63d4fd
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg_2_5/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg_2_5/package.nix b/pkgs/tools/security/gnupg_2_5/package.nix
index 296831643de5..849bd1dabe90 100644
--- a/pkgs/tools/security/gnupg_2_5/package.nix
+++ b/pkgs/tools/security/gnupg_2_5/package.nix
@@ -73,8 +73,6 @@ stdenv.mkDerivation rec {
     ./accept-subkeys-with-a-good-revocation-but-no-self-sig.patch
     ./24-allow-import-of-previously-known-keys-even-without-UI.patch
     ./24-revert-rfc4880bis-defaults.patch
-    # Patch for DoS vuln from https://seclists.org/oss-sec/2022/q3/27
-    # ./v3-0001-Disallow-compressed-signatures-and-certificates.patch
   ];
 
   postPatch = ''
