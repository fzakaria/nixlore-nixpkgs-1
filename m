From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jefferson: relax cstruct dependency
Date: Sun, 09 Feb 2025 21:53:33 +0000
Message-ID: <380735.patch.6ca1674e4c54@nixpkgs.nixlore.dev>
In-Reply-To: <380735@nixpkgs.nixlore.dev>
References: <380735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380735/commits/6ca1674e4c5424a9738dbd40272646cdb8f64b9b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jefferson/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/je/jefferson/package.nix b/pkgs/by-name/je/jefferson/package.nix
index 62e57693c532..81b27588147f 100644
--- a/pkgs/by-name/je/jefferson/package.nix
+++ b/pkgs/by-name/je/jefferson/package.nix
@@ -26,6 +26,8 @@ python3.pkgs.buildPythonApplication rec {
     lzallright
   ];
 
+  pythonRelaxDeps = [ "cstruct" ];
+
   pythonImportsCheck = [
     "jefferson"
   ];
