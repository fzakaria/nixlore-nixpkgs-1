From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] imgui: drop unused variables
Date: Wed, 26 Mar 2025 23:29:41 +0000
Message-ID: <393542.patch.13e18cd42a04@nixpkgs.nixlore.dev>
In-Reply-To: <393542@nixpkgs.nixlore.dev>
References: <393542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393542/commits/13e18cd42a04ac490171493bfe77623ff8fc8e26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
index 5583d31bbf5c..cc1e4ffaa222 100644
--- a/pkgs/by-name/im/imgui/package.nix
+++ b/pkgs/by-name/im/imgui/package.nix
@@ -45,7 +45,7 @@
   IMGUI_FREETYPE ? false,
   IMGUI_FREETYPE_LUNASVG ? false,
   IMGUI_USE_WCHAR32 ? false,
-}@args:
+}:
 let
   vcpkgRevs.postSdl3 = lib.versionAtLeast vcpkg.version "2025.03.19";
   vcpkgRevs.others = !vcpkgRevs.postSdl3;
