From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kexec-tools: Set meta.mainProgram to kexec
Date: Fri, 16 May 2025 17:47:34 +0000
Message-ID: <407683.patch.c59a107bdbf4@nixpkgs.nixlore.dev>
In-Reply-To: <407683@nixpkgs.nixlore.dev>
References: <407683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407683/commits/c59a107bdbf4ba6143f57867dd86c81f31390327
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb8dcb7793fc658d8ef65530bf41582dad87a829)
---
 pkgs/by-name/ke/kexec-tools/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index f546ac0e3747..480503252afc 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -62,5 +62,6 @@ stdenv.mkDerivation rec {
       "sparc64-linux"
     ];
     license = licenses.gpl2Only;
+    mainProgram = "kexec";
   };
 }
