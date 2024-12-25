From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] Updated package.nix
Date: Wed, 25 Dec 2024 17:02:55 +0000
Message-ID: <368162.patch.97c2795e1277@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/97c2795e1277eb3e931952790ac50e3f43671d23
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manager-io/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index 4e83d08e6bd6..76f30c234d0a 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -14,7 +14,6 @@
 let
   pname = "manager-io";
   version = "24.12.23.1999";
-  name = "${pname}-${version}";
   src = fetchurl {
     url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
     hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
