From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaxtyping: 0.3.1 -> 0.3.2
Date: Wed, 23 Apr 2025 10:52:46 +0000
Message-ID: <401098.patch.5af1a57eb108@nixpkgs.nixlore.dev>
In-Reply-To: <401098@nixpkgs.nixlore.dev>
References: <401098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401098/commits/5af1a57eb1084f70e2ae263c579aef4363e0ad78
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jaxtyping/compare/refs/tags/v0.3.1...refs/tags/v0.3.2

Changelog: https://github.com/patrick-kidger/jaxtyping/releases/tag/v0.3.2
---
 pkgs/development/python-modules/jaxtyping/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index 4d557ef3cb68..83d4ad031b7d 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -23,14 +23,14 @@
 let
   self = buildPythonPackage rec {
     pname = "jaxtyping";
-    version = "0.3.1";
+    version = "0.3.2";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "google";
       repo = "jaxtyping";
       tag = "v${version}";
-      hash = "sha256-rEKZ04R6PwDTk76KSjPprn58RUIQ+U8WVlxgrAwktLI=";
+      hash = "sha256-zRuTOt9PqFGDZbSGvkzxIWIi3z+vU0FmAEecPRcGy2w=";
     };
 
     build-system = [ hatchling ];
