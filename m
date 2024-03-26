From: "Janez Troha" <239513+dz0ny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix typo
Date: Tue, 26 Mar 2024 11:54:14 +0000
Message-ID: <299164.patch.360e95fb4803@nixpkgs.nixlore.dev>
In-Reply-To: <299164@nixpkgs.nixlore.dev>
References: <299164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299164/commits/360e95fb480336cfb9cb962fd1554e7f62bd234a
X-GitHub-Login: dz0ny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ogen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ogen/default.nix b/pkgs/tools/networking/ogen/default.nix
index 1bb350b01522..7e73e72d073f 100644
--- a/pkgs/tools/networking/ogen/default.nix
+++ b/pkgs/tools/networking/ogen/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     owner = "ogen-go";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-ZjeA9ogyMsoByBzdvikut93JT6s+8m1AyyPFtwEcYwY="
+    hash = "sha256-ZjeA9ogyMsoByBzdvikut93JT6s+8m1AyyPFtwEcYwY=";
   };
 
   vendorHash = "sha256-EL8FcAnDMekHBIDRdGqQO4JNESjGC7MQ5aUcDkRqrbg=";
