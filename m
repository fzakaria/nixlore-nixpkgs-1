From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playonlinux: add python dependency pyasyncore
Date: Fri, 18 Oct 2024 16:38:54 +0000
Message-ID: <349576.patch.776505617236@nixpkgs.nixlore.dev>
In-Reply-To: <349576@nixpkgs.nixlore.dev>
References: <349576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349576/commits/77650561723637cce4e1ae3eeb784825828792ab
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/playonlinux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
index 92b29ee71736..747a6eb4fd2a 100644
--- a/pkgs/applications/misc/playonlinux/default.nix
+++ b/pkgs/applications/misc/playonlinux/default.nix
@@ -64,6 +64,7 @@ let
     wxpython
     setuptools
     natsort
+    pyasyncore
   ]);
 
 in stdenv.mkDerivation {
