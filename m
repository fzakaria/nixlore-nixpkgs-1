From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mypaint: fetchFromGitHub rev -> tag
Date: Tue, 07 Jan 2025 07:52:57 +0000
Message-ID: <371714.patch.81fcdc96cfbd@nixpkgs.nixlore.dev>
In-Reply-To: <371714@nixpkgs.nixlore.dev>
References: <371714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371714/commits/81fcdc96cfbdf45511e66b07951c0ac760a0be42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7579f374f5923b67d36cf293b045aece77fcd97)
---
 pkgs/by-name/my/mypaint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index 042f91cd50ce..c9ff4b251bb2 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -35,7 +35,7 @@ buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "mypaint";
     repo = "mypaint";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-rVKcxzWZRLcuxK8xRyRgvitXAh4uOEyqHswLeTdA2Mk=";
     fetchSubmodules = true;
   };
