From: "500InternalError" <39024699+500InternalError@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update default.nix
Date: Mon, 01 Apr 2024 01:43:16 +0000
Message-ID: <300594.patch.a1d58f31bd82@nixpkgs.nixlore.dev>
In-Reply-To: <300594@nixpkgs.nixlore.dev>
References: <300594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300594/commits/a1d58f31bd8223ce9479a7efc9e530901bb97dfc
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/asusctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
index 9d0861287456..1b0504e7520e 100644
--- a/pkgs/applications/system/asusctl/default.nix
+++ b/pkgs/applications/system/asusctl/default.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
     owner = "asus-linux";
     repo = "asusctl";
     rev = version;
-    hash = "sha256-WDbUgvWExk5cs2cpjo88CiROdEbc01o2DELhRi9gju4=";
+    hash = "sha256-H8x3nfOFRv9DkbDkFw+LO1tdHiVyU3SzetqED4twPSk=";
   };
 
   cargoHash = "";
