From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/35] cosmic-osd: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:35 +0000
Message-ID: <599787.patch.b321d423a846@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/b321d423a846b489b3655c85476942e83ccbf1dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112035.sgvCmp_BYUibexZQBC2upPqEyl9wSWCp6Kv2ScQZVBs@z>

Diff: https://github.com/pop-os/cosmic-osd/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 6618b1a0e703eb41b4ff9b4a044226615a251c36)
---
 pkgs/by-name/co/cosmic-osd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
index 38129e21e7de..6f71b0c79be5 100644
--- a/pkgs/by-name/co/cosmic-osd/package.nix
+++ b/pkgs/by-name/co/cosmic-osd/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-osd";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-osd";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-nPW7WN2NyNs1+K4tEQDeWbQZGOh38Wu92bRcsIkiG/s=";
+    hash = "sha256-psA8Q6qAFo/jLweOLHUfoxfs+KoqBHdPVy562lCGNLc=";
   };
 
-  cargoHash = "sha256-Ej58B9e6v8JOnBDdFXXbrDCz6pWqAhGKKtCZSjAhilU=";
+  cargoHash = "sha256-cfj2RPocm+i2J35Pt2dfGil2n7E0eG6Ln0s9Jj9ZqNA=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
