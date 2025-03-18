From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.flask-limiter: update dependencies
Date: Tue, 18 Mar 2025 19:22:17 +0000
Message-ID: <391053.patch.b2d3cfadbeb8@nixpkgs.nixlore.dev>
In-Reply-To: <391053@nixpkgs.nixlore.dev>
References: <391053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391053/commits/b2d3cfadbeb8228c0e24dbe6bcbe5dd8aa664eb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-limiter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flask-limiter/default.nix b/pkgs/development/python-modules/flask-limiter/default.nix
index 9a51c82cd719..85a977d01eb0 100644
--- a/pkgs/development/python-modules/flask-limiter/default.nix
+++ b/pkgs/development/python-modules/flask-limiter/default.nix
@@ -46,7 +46,6 @@ buildPythonPackage rec {
     limits
     ordered-set
     rich
-    typing-extensions
   ];
 
   optional-dependencies = {
