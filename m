From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] libchewing: 0.5.1-unstable-2020-06-27 -> 0.6.0
Date: Thu, 07 Nov 2024 12:24:00 +0000
Message-ID: <354218.patch.33f9cdd025e4@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/33f9cdd025e42ca9d43163e4239bf3706c073f1f
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchewing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
index 416013bab2f6..6c41a2c15c30 100644
--- a/pkgs/by-name/li/libchewing/package.nix
+++ b/pkgs/by-name/li/libchewing/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libchewing";
-  version = "0.5.1-unstable-2020-06-27";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "chewing";
     repo = "libchewing";
-    rev = "452f6221fbad90c0706a3963b17e226216e40dd7";
-    sha256 = "sha256-w3/K2O/CU+XVzqzVCYJyq1vLgToN6iIUhJ9J7ia4p9E=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-X+4Rr5Mfc4qeJxmHczu4MKgHBvQN1rhqUrJSx8SFnDk=";
   };
 
   buildInputs = [ sqlite ];
