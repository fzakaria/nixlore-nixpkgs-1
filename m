From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.gql: enable darwin build
Date: Tue, 09 Jan 2024 09:58:22 +0000
Message-ID: <279783.patch.7b96257a6795@nixpkgs.nixlore.dev>
In-Reply-To: <279783@nixpkgs.nixlore.dev>
References: <279783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279783/commits/7b96257a6795bf533129aa8bb5473866073cb4f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gql/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 29ea044c328e..37fa70e28efe 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     hash = "sha256-yX6NbtGxBa3lL/bS3j2ouTPku6a4obqNGx1xRzx+Skk=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeBuildInputs = [
     setuptools
   ];
