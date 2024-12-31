From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: 0.70.0 -> 1.0.1
Date: Tue, 31 Dec 2024 02:17:04 +0000
Message-ID: <369555.patch.9c6528bd8c2d@nixpkgs.nixlore.dev>
In-Reply-To: <369555@nixpkgs.nixlore.dev>
References: <369555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369555/commits/9c6528bd8c2d903c3943ad3cfcaecb32d7ca2f7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-policy-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 50d924790557..201bcb214ade 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -14,13 +14,13 @@ assert
 
 buildGoModule rec {
   pname = "open-policy-agent";
-  version = "0.70.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa";
     rev = "v${version}";
-    hash = "sha256-7br0rxhVNH+lt+gWwFSuYCBmZMrejLatWJyVNcQ95NA=";
+    hash = "sha256-b1rQ/FoNfzDgc/tDDJad9Ww9GMQyV6njiTdB+x6IhJs=";
   };
 
   vendorHash = null;
