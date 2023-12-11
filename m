From: "fedx" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.9.1 -> 4.9.2
Date: Mon, 11 Dec 2023 01:08:36 +0000
Message-ID: <273457.patch.0fdc7bc6b5d3@nixpkgs.nixlore.dev>
In-Reply-To: <273457@nixpkgs.nixlore.dev>
References: <273457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273457/commits/0fdc7bc6b5d3cba6eadc1ba562a2efef535411dc
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/quickemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index a8286ef5df9d..576c827e84b0 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -50,13 +50,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "4.9.1";
+  version = "4.9.2";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
     rev = version;
-    hash = "sha256-tWl16dd0a6pDz+cUZx9Ku2ov+LJZabR2cDso5tPbML4=";
+    hash = "sha256-StYgnFBnEJUkJDyFluMm01xhgejXc99AEldGGxIvZU0=";
   };
 
   postPatch = ''
