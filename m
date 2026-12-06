From: "Philipp Reiter" <79789337+preiter93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix: enable strictDeps
Date: Sun, 06 Dec 2026 16:20:12 +0000
Message-ID: <598363.patch.82356ad1e320@nixpkgs.nixlore.dev>
In-Reply-To: <598363@nixpkgs.nixlore.dev>
References: <598363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598363/commits/82356ad1e320e14211f6392dc8c7181d10e84926
X-GitHub-Login: preiter93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wireman/package.nix b/pkgs/by-name/wi/wireman/package.nix
index 467f55197f7c..33816c284ad6 100644
--- a/pkgs/by-name/wi/wireman/package.nix
+++ b/pkgs/by-name/wi/wireman/package.nix
@@ -10,6 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.6.0";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "preiter93";
