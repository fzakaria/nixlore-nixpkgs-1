From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcdreforged: remove disabled line
Date: Mon, 10 Jun 2024 00:14:42 +0000
Message-ID: <318653.patch.2851412a92f3@nixpkgs.nixlore.dev>
In-Reply-To: <318653@nixpkgs.nixlore.dev>
References: <318653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318653/commits/2851412a92f34260da77edc4a343b9b46e3ca9c5
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcdreforged/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
index 86a03bdc1f96..d88e84b3a50f 100644
--- a/pkgs/by-name/mc/mcdreforged/package.nix
+++ b/pkgs/by-name/mc/mcdreforged/package.nix
@@ -18,8 +18,6 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-MLub++mkkB/jshpHJXtqgIhs7Gcb4jHUyHqGE65S8A8=";
   };
 
-  disabled = python3.pkgs.pythonOlder "3.8";
-
   build-system = [ python3.pkgs.setuptools ];
 
   dependencies = with python3.pkgs; [
