From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] python3Packages.eventkit: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:50 +0000
Message-ID: <383487.patch.8d9f4201fc91@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/8d9f4201fc91e58b648e33587ac1aab32bdd9171
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/eventkit/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/eventkit/default.nix b/pkgs/development/python-modules/eventkit/default.nix
index fb25e87fd953..c9c36d91d534 100644
--- a/pkgs/development/python-modules/eventkit/default.nix
+++ b/pkgs/development/python-modules/eventkit/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage {
   src = fetchPypi { inherit pname version hash; };
 
   propagatedBuildInputs = [ numpy ];
-  dontUseSetuptoolsCheck = true;
 
   meta = with lib; {
     homepage = "https://github.com/erdewit/eventkit";
