From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.gql: enable for darwin
Date: Wed, 28 May 2025 20:21:39 +0000
Message-ID: <411879.patch.21c0566861fa@nixpkgs.nixlore.dev>
In-Reply-To: <411879@nixpkgs.nixlore.dev>
References: <411879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411879/commits/21c0566861fa96cf941932d409497cf5a561211e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gql/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index d36bb01b1bc3..818d16cfd922 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -109,6 +109,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "gql" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "GraphQL client in Python";
     homepage = "https://github.com/graphql-python/gql";
