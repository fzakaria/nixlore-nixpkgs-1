From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm-fido: fix typo of ldflags
Date: Sat, 12 Dec 2026 02:16:52 +0000
Message-ID: <601134.patch.49bfd844e627@nixpkgs.nixlore.dev>
In-Reply-To: <601134@nixpkgs.nixlore.dev>
References: <601134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601134/commits/49bfd844e627cd00e3ba9e12a5b981ff47ecf057
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm-fido/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/tp/tpm-fido/package.nix b/pkgs/by-name/tp/tpm-fido/package.nix
index 8fd67b27d920..a56e98f3ca03 100644
--- a/pkgs/by-name/tp/tpm-fido/package.nix
+++ b/pkgs/by-name/tp/tpm-fido/package.nix
@@ -22,10 +22,7 @@ buildGoModule {
     pinentry-tty
   ];
 
-  ldFlags = [
-    "-s "
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
   meta = {
     description = "WebAuthn/U2F token protected by a TPM";
