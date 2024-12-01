From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: 17.37.1 -> 17.37.2
Date: Sun, 01 Dec 2024 11:31:59 +0000
Message-ID: <360743.patch.971dc5da77c4@nixpkgs.nixlore.dev>
In-Reply-To: <360743@nixpkgs.nixlore.dev>
References: <360743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360743/commits/971dc5da77c433d2618a15b02ed2e33ab259f13c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/netlify-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index 59ac34156b39..97ac938ef17f 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage rec {
   pname = "netlify-cli";
-  version = "17.37.1";
+  version = "17.37.2";
 
   src = fetchFromGitHub {
     owner = "netlify";
     repo = "cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-34WvnbvLv2bB8CTlFKf351eQ5enYRhDqHoHRvJTBq4M=";
+    hash = "sha256-1UaIPCzyHMKNJfDFILPYIrjHwzHAmlYNk+aHZM1Bp6Q=";
   };
 
-  npmDepsHash = "sha256-zbr8TVCIKa/x5vzc3bR++qDcu0AuAgq1rfE69rytCWw=";
+  npmDepsHash = "sha256-pJaNdR9jyFSdfE+yLnQn9/Gbq2CbH6y3aEVbpg3Ft/o=";
 
   buildInputs = [ vips ];
   nativeBuildInputs = [ pkg-config ];
