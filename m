From: "Qubic" <ThatQubicWah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: set meta.mainProgram
Date: Fri, 07 Jun 2024 17:29:39 +0000
Message-ID: <318056.patch.93c7b156441e@nixpkgs.nixlore.dev>
In-Reply-To: <318056@nixpkgs.nixlore.dev>
References: <318056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318056/commits/93c7b156441eb80d0ff119318fbd36f8e5dae541
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gdb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
index 30f824c4e476..fd15916fdfe1 100644
--- a/pkgs/development/tools/misc/gdb/default.nix
+++ b/pkgs/development/tools/misc/gdb/default.nix
@@ -140,6 +140,8 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
+    mainProgram = "gdb";
+
     description = "The GNU Project debugger";
 
     longDescription = ''
