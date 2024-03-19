From: "Jerry Starke" <42114389+JerrySM64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxKernel.kernels.linux_zen: 6.8-zen1 -> 6.8.1-zen1
Date: Tue, 19 Mar 2024 17:37:06 +0000
Message-ID: <297235.patch.57e7377d1e5a@nixpkgs.nixlore.dev>
In-Reply-To: <297235@nixpkgs.nixlore.dev>
References: <297235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297235/commits/57e7377d1e5a4f3be0ef80065bc9c80db6f12e84
X-GitHub-Login: JerrySM64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index d8261beb1764..9d9ed7494df3 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -4,9 +4,9 @@ let
   # comments with variant added for update script
   # ./update-zen.py zen
   zenVariant = {
-    version = "6.8"; #zen
+    version = "6.8.1"; #zen
     suffix = "zen1"; #zen
-    sha256 = "19rsi8747xw5lsq4pwizq2va6inmwrywgy8b5f2ppcd6ny0whn1i"; #zen
+    sha256 = "15mz6nc1rcil830rin2dyaa7bygqzki5mxabsfivlhnsdpcb86sj"; #zen
     isLqx = false;
   };
   # ./update-zen.py lqx
