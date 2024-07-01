From: "Godefroid Chapelle" <gotcha@bubblenet.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update astral-sh uv to 0.2.18
Date: Mon, 01 Jul 2024 15:21:02 +0000
Message-ID: <323829.patch.011b3643f039@nixpkgs.nixlore.dev>
In-Reply-To: <323829@nixpkgs.nixlore.dev>
References: <323829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323829/commits/011b3643f039e9db242d0c099b66679202d9eb1d
X-GitHub-Login: gotcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 8590c1bee0e5..5967bc149fe1 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "uv";
-  version = "0.2.15";
+  version = "0.2.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     rev = "refs/tags/${version}";
-    hash = "sha256-dHw08huVslrePcZvIXhui87bPGp5+CChiN+DtY7bLVw=";
+    hash = "sha256-tg3zRakZsnf7xBjs5tSlkmhkhHp5HGs6dwrTmdZBTl4=";
   };
 
   cargoDeps = rustPlatform.importCargoLock {
