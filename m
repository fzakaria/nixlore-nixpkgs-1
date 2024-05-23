From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nekoray: add qtwayland to buildInputs
Date: Thu, 23 May 2024 10:58:21 +0000
Message-ID: <313954.patch.a941b681820d@nixpkgs.nixlore.dev>
In-Reply-To: <313954@nixpkgs.nixlore.dev>
References: <313954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313954/commits/a941b681820d3cbc401c17381525142efd7c5669
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20b978ef0a20cc7a2d07afcecdbabfdd9d2c7eb0)
---
 pkgs/by-name/ne/nekoray/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/nekoray/package.nix b/pkgs/by-name/ne/nekoray/package.nix
index 1fda18056a6e..5b648feddb1c 100644
--- a/pkgs/by-name/ne/nekoray/package.nix
+++ b/pkgs/by-name/ne/nekoray/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libsForQt5.qtbase
     libsForQt5.qttools
+    libsForQt5.qtwayland
     libsForQt5.qtx11extras
     protobuf
     yaml-cpp
