From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ty: add GaetanLepage to maintainers
Date: Tue, 20 May 2025 20:37:58 +0000
Message-ID: <409183.patch.02b41fd27a78@nixpkgs.nixlore.dev>
In-Reply-To: <409183@nixpkgs.nixlore.dev>
References: <409183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409183/commits/02b41fd27a78a2f07ef862b65faf2267bae6dfc4
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup from https://github.com/NixOS/nixpkgs/pull/409234
---
 pkgs/by-name/ty/ty/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index cfb8a4ca6afb..79ab77df9ab4 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -83,6 +83,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/astral-sh/ty/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "ty";
-    maintainers = [ lib.maintainers.bengsparks ];
+    maintainers = with lib.maintainers; [
+      bengsparks
+      GaetanLepage
+    ];
   };
 })
