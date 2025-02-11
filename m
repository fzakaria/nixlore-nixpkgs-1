From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/49] haskellPackages.warp-systemd: fix indent
Date: Tue, 11 Feb 2025 20:14:14 +0000
Message-ID: <381264.patch.33b132c6557a@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/33b132c6557a38e9140bf47ba0afbae1191ef1bd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 75c78c993166..ea9f7bd9df90 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2865,8 +2865,8 @@ self: super: {
       sha256 = "1q0n7338rjz7zl6xpw51lljp7xw1gl128s1d5877kfil3fc23npp";
     }) super.http2-client;
 
-    # 2025-01-23: jailbreak to allow base >= 4.17
-    warp-systemd = doJailbreak super.warp-systemd;
+  # 2025-01-23: jailbreak to allow base >= 4.17
+  warp-systemd = doJailbreak super.warp-systemd;
 
   yesod-core = appendPatch
     (fetchpatch {
