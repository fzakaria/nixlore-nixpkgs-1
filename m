From: "kraanzu" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Smassh: 3.1.6 -> 3.1.7
Date: Sun, 01 Jun 2025 16:49:58 +0000
Message-ID: <412980.patch.b96f7af25ee4@nixpkgs.nixlore.dev>
In-Reply-To: <412980@nixpkgs.nixlore.dev>
References: <412980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412980/commits/b96f7af25ee47875feb3165df7e4c0c7773de41f
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smassh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smassh/package.nix b/pkgs/by-name/sm/smassh/package.nix
index 89b42204c16f..3ef133e6c9e2 100644
--- a/pkgs/by-name/sm/smassh/package.nix
+++ b/pkgs/by-name/sm/smassh/package.nix
@@ -11,14 +11,14 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "smassh";
-  version = "3.1.6";
+  version = "3.1.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kraanzu";
     repo = "smassh";
     rev = "v${version}";
-    hash = "sha256-P0fZHSsaKIwJspEBxM5MEK3Z4kemXJWlIOQI9cmvlF4=";
+    hash = "sha256-i04DzsurF6sMMBHZjBOrkKKmkn6Nt6uF27QXABE3igg=";
   };
 
   nativeBuildInputs = with python3.pkgs; [ poetry-core ];
