From: =?utf-8?q?Lo=C3=AFc_Reynier?= <88983487+loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/fo/foxmarks/package.nix
Date: Fri, 18 Oct 2024 18:28:59 +0000
Message-ID: <349592.patch.cf9c82a24236@nixpkgs.nixlore.dev>
In-Reply-To: <349592@nixpkgs.nixlore.dev>
References: <349592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349592/commits/cf9c82a24236e0cb7847da1823d3b0fae028067c
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/fo/foxmarks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foxmarks/package.nix b/pkgs/by-name/fo/foxmarks/package.nix
index c40a50a1eda4..289719b3c2a2 100644
--- a/pkgs/by-name/fo/foxmarks/package.nix
+++ b/pkgs/by-name/fo/foxmarks/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "zer0-x";
-    repo = pname;
+    repo = "foxmarks";
     rev = "v${version}";
     hash = "sha256-tkmmu6A7vqK4yO9zHjVEeACaOHP3+hJQLBK7p/Svn7Q=";
   };
