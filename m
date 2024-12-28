From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resholve: convert ref in documentation to use tag
Date: Sat, 28 Dec 2024 18:14:59 +0000
Message-ID: <368880.patch.f194c4c51a43@nixpkgs.nixlore.dev>
In-Reply-To: <368880@nixpkgs.nixlore.dev>
References: <368880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368880/commits/f194c4c51a43dadaca0be832ccc8797f437d3b18
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/resholve/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
index 3d8ae6d966f3..7c8d8d14ce2b 100644
--- a/pkgs/development/misc/resholve/README.md
+++ b/pkgs/development/misc/resholve/README.md
@@ -57,7 +57,7 @@ resholve.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "goss-org";
     repo = "goss";
-    rev = "refs/tags/v${version}";
+    tag = version;
     hash = "sha256-FDn1OETkYIpMenk8QAAHvfNZcSzqGl5xrD0fAZPVmRM=";
   };
 
