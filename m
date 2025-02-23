From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftune: 0-unstable-2025-01-17 -> 0-unstable-2025-02-13
Date: Sun, 23 Feb 2025 23:15:31 +0000
Message-ID: <384626.patch.9cf09b42c8da@nixpkgs.nixlore.dev>
In-Reply-To: <384626@nixpkgs.nixlore.dev>
References: <384626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384626/commits/9cf09b42c8da024ce3091b901fcd5c554b31ab73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftune/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bp/bpftune/package.nix b/pkgs/by-name/bp/bpftune/package.nix
index d89f392807fc..44b771e9d9e2 100644
--- a/pkgs/by-name/bp/bpftune/package.nix
+++ b/pkgs/by-name/bp/bpftune/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bpftune";
-  version = "0-unstable-2025-01-17";
+  version = "0-unstable-2025-02-13";
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "bpftune";
-    rev = "3c6ce4fc0c963610b7bada0ad6bac31c43eaab2e";
-    hash = "sha256-0f9cbJgZqGlatMSCKjNsT1NniyrteRANHR1Fj8o4J0c=";
+    rev = "2f73157b0e6f15034d898f3f92a376e89c3e3819";
+    hash = "sha256-0hgTJkGEU1xw2aCvTbhMVOz6EKtICrBqVPwIh5vxCOI=";
   };
 
   postPatch = ''
