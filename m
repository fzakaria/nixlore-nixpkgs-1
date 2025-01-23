From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] valkey: 8.0.1 -> 8.0.2
Date: Thu, 23 Jan 2025 11:41:26 +0000
Message-ID: <376083.patch.1b69089de831@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/1b69089de831f07a5ed7c0f14843201db243e5cb
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d197fd2994a57c143cfb2d419ff1d1b029b357cd)
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 8eca5d228869..463cec95f523 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "8.0.1";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-WB0blQLxQOTkK8UGsH6WISZAisUAtGIDfjoc4RnPSew=";
+    hash = "sha256-05EuPjVokzfJxhrnvFHD7prwt5y7gPxemeDIkLML7lw=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
