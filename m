From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] lib3270: mark broken on darwin
Date: Fri, 27 Jun 2025 07:35:01 +0000
Message-ID: <420458.patch.e963262422fb@nixpkgs.nixlore.dev>
In-Reply-To: <420458@nixpkgs.nixlore.dev>
References: <420458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420458/commits/e963262422fb40586abdcc580d7db48cdd7f1a81
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib3270/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/lib3270/package.nix b/pkgs/by-name/li/lib3270/package.nix
index 62fc3147541d..dad56b9ffd40 100644
--- a/pkgs/by-name/li/lib3270/package.nix
+++ b/pkgs/by-name/li/lib3270/package.nix
@@ -53,5 +53,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/PerryWerneck/lib3270";
     license = licenses.lgpl3Plus;
     maintainers = [ maintainers.vifino ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
