From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python312Packages.flask-versioned: fix version
Date: Sun, 12 Jan 2025 05:11:49 +0000
Message-ID: <373118.patch.b019a951eb66@nixpkgs.nixlore.dev>
In-Reply-To: <373118@nixpkgs.nixlore.dev>
References: <373118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373118/commits/b019a951eb66ca0a98a60a0b7b6ef1475b51dd83
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-versioned/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-versioned/default.nix b/pkgs/development/python-modules/flask-versioned/default.nix
index 07bb5cbe40b1..aad90cef178b 100644
--- a/pkgs/development/python-modules/flask-versioned/default.nix
+++ b/pkgs/development/python-modules/flask-versioned/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "flask-versioned";
-  version = "0.9.4-20101221";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "pilt";
