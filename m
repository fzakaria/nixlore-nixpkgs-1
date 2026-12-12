From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] agi: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:22:44 +0000
Message-ID: <601260.patch.de4e4a2527ff@nixpkgs.nixlore.dev>
In-Reply-To: <601260@nixpkgs.nixlore.dev>
References: <601260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601260/commits/de4e4a2527ff372bf80d4298d22e8fddaec085a8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ag/agi/package.nix b/pkgs/by-name/ag/agi/package.nix
index e6476419c846..2e81bf78c35a 100644
--- a/pkgs/by-name/ag/agi/package.nix
+++ b/pkgs/by-name/ag/agi/package.nix
@@ -22,6 +22,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-Yawl6InBYSWNw3clHyGAeC2PVfXEzWmbd6vcYrqAPO0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     wrapGAppsHook3
     gdk-pixbuf
