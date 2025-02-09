From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bwa-mem2: add apraga as maintainer
Date: Sun, 09 Feb 2025 21:03:52 +0000
Message-ID: <380725.patch.5bfb437d3388@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725/commits/5bfb437d33886bc82f74a6af40c83e1b65da3bdb
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bwa-mem2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bw/bwa-mem2/package.nix b/pkgs/by-name/bw/bwa-mem2/package.nix
index ad1bc23399cd..f0f6cb7c0b8f 100644
--- a/pkgs/by-name/bw/bwa-mem2/package.nix
+++ b/pkgs/by-name/bw/bwa-mem2/package.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/bwa-mem2/bwa-mem2/";
     changelog = "https://github.com/bwa-mem2/bwa-mem2/blob/${finalAttrs.src.rev}/NEWS.md";
     platforms = platforms.x86_64;
-    maintainers = with maintainers; [ alxsimon ];
+    maintainers = with maintainers; [ apraga ];
   };
 })
