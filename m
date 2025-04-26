From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: 8.0.2 -> 8.0.3
Date: Sat, 26 Apr 2025 16:06:49 +0000
Message-ID: <402067.patch.f0afe1f147cf@nixpkgs.nixlore.dev>
In-Reply-To: <402067@nixpkgs.nixlore.dev>
References: <402067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402067/commits/f0afe1f147cf4682f45da64b8ba04be5bb204409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-21605.

Changes:
https://github.com/valkey-io/valkey/releases/tag/8.0.3
(cherry picked from commit eb1a88bfb457761339caffb04b1bab4845cf6501)
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index bca8fa9c5302..5f19308433d7 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "8.0.2";
+  version = "8.0.3";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-05EuPjVokzfJxhrnvFHD7prwt5y7gPxemeDIkLML7lw=";
+    hash = "sha256-IzerctJUc478dJu2AH20s/A3psiAZWDjQG3USQWqpos=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
