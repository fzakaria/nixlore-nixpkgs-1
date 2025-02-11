From: "drew-dirac" <drew@diracinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] formatting
Date: Tue, 11 Feb 2025 17:01:21 +0000
Message-ID: <381225.patch.4d368d73726a@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225/commits/4d368d73726a9d193cf2756e791a7eafb1c57ad1
X-GitHub-Login: drew-dirac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/CGAL/5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/CGAL/5.nix b/pkgs/development/libraries/CGAL/5.nix
index 3cd02b75cb92..2615fc73d02d 100644
--- a/pkgs/development/libraries/CGAL/5.nix
+++ b/pkgs/development/libraries/CGAL/5.nix
@@ -40,4 +40,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     maintainers = [ maintainers.raskin ];
   };
-}
\ No newline at end of file
+}
