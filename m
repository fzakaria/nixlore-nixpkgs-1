From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plasma-panel-colorizer: enable strictDeps
Date: Thu, 17 Oct 2024 21:34:17 +0000
Message-ID: <349385.patch.a25a056294fd@nixpkgs.nixlore.dev>
In-Reply-To: <349385@nixpkgs.nixlore.dev>
References: <349385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349385/commits/a25a056294fd911badbfb0ec96245543a72851d0
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasma-panel-colorizer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
index ad599a42a6bb..a60aab0957e5 100644
--- a/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
+++ b/pkgs/by-name/pl/plasma-panel-colorizer/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.plasma-desktop
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeBool "INSTALL_PLASMOID" true)
     (lib.cmakeBool "BUILD_PLUGIN" true)
