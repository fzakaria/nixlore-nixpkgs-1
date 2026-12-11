From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] abracadabra: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:45 +0000
Message-ID: <601000.patch.1f1b09776264@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000/commits/1f1b0977626403ea8a40287f6766702ffb9d92b1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abracadabra/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ab/abracadabra/package.nix b/pkgs/by-name/ab/abracadabra/package.nix
index ce208ece0990..349d6e0e09c8 100644
--- a/pkgs/by-name/ab/abracadabra/package.nix
+++ b/pkgs/by-name/ab/abracadabra/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wc2DuBUnD5AWjDUez2ZlgnJ4Kh2kizoJyW0evV3Iics=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
