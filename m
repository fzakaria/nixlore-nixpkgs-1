From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/daff/default.nix
Date: Mon, 26 Feb 2024 16:15:53 +0000
Message-ID: <291597.patch.bc06b7de0a1c@nixpkgs.nixlore.dev>
In-Reply-To: <291597@nixpkgs.nixlore.dev>
References: <291597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291597/commits/bc06b7de0a1cd5fbf473f12beda112fcbecb5b08
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daff/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/daff/default.nix b/pkgs/development/python-modules/daff/default.nix
index 7b53198fc9f4..59c2e1bfc38b 100644
--- a/pkgs/development/python-modules/daff/default.nix
+++ b/pkgs/development/python-modules/daff/default.nix
@@ -12,6 +12,9 @@ buildPythonPackage rec {
     sha256 = "sha256-ItDan9ajJ1tUySapyXsYD5JYqtZRE+oY8/7FLLrc2Bg=";
   };
 
+  # there are no tests
+  doCheck = false;
+
   pythonImportsCheck = [
     "daff"
   ];
