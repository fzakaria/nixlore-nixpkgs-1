From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Update package.nix
Date: Sun, 24 Nov 2024 03:32:49 +0000
Message-ID: <358612.patch.f52eb3ce1a77@nixpkgs.nixlore.dev>
In-Reply-To: <358612@nixpkgs.nixlore.dev>
References: <358612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358612/commits/f52eb3ce1a778cbe9522b6ba0e92d43753b475f0
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distant/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/di/distant/package.nix b/pkgs/by-name/di/distant/package.nix
index d1741dfca9a5..4161237eb325 100644
--- a/pkgs/by-name/di/distant/package.nix
+++ b/pkgs/by-name/di/distant/package.nix
@@ -31,8 +31,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/chipsenkbeil/distant";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      chipsenkbeil
-      westernwontons
       fe2-Nyxar
     ];
   };
