From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dput-ng: fix eval
Date: Thu, 12 Dec 2024 10:23:11 +0000
Message-ID: <364540.patch.156d179d4b8b@nixpkgs.nixlore.dev>
In-Reply-To: <364540@nixpkgs.nixlore.dev>
References: <364540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364540/commits/156d179d4b8b172c962ed58a730298331c480615
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dput-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
index bdeddc292643..ababbef6edf0 100644
--- a/pkgs/by-name/dp/dput-ng/package.nix
+++ b/pkgs/by-name/dp/dput-ng/package.nix
@@ -30,7 +30,7 @@ python3.pkgs.buildPythonApplication {
     sphinx
     coverage
     xdg
-    debian
+    python-debian
   ];
 
   postInstall = ''
