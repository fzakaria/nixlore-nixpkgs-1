From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mautrix-telegram: 26.09 -> 26.11
Date: Sun, 01 Nov 2026 14:10:09 +0000
Message-ID: <581772.patch.6cedce38d34d@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/6cedce38d34d5d7ec9fd7f55cb222e1146ee4456
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 pkgs/by-name/ma/mautrix-telegram/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index a69b0fa301f3..e8ee4f9627ce 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -11,9 +11,9 @@
 
 buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "26.09";
+  version = "26.11";
   # Git tags use a different version scheme from the bridge's reported version.
-  tag = "v0.2609.0";
+  tag = "v0.2611.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,10 +22,10 @@ buildGoModule (finalAttrs: {
     owner = "mautrix";
     repo = "telegram";
     inherit (finalAttrs) tag;
-    hash = "sha256-M8kQap14MRh3tlqOe7JxLkJlsNsJY/COztv0AqvdgF0=";
+    hash = "sha256-z3jfjQyh47scBjHNThLn5DluSSS4fT21NAibWyD5Iqc=";
   };
 
-  vendorHash = "sha256-qW/v/QmhQRF2SAMUNXE2mfVGVEp+DU3gESWVRKHqfGM=";
+  vendorHash = "sha256-byvTXR7gy6b/TIVfJ8bwMC/D9vqn6iwjoxBE1gkBNBc=";
 
   ldflags = [
     "-s"
