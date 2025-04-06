From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] net-tools: adjust homepage to have index-able URL
Date: Sun, 06 Apr 2025 15:54:06 +0000
Message-ID: <396587.patch.aa36ab53e2ae@nixpkgs.nixlore.dev>
In-Reply-To: <396587@nixpkgs.nixlore.dev>
References: <396587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396587/commits/aa36ab53e2ae48595a145b2fde88d0836d093a33
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/net-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index 4361f28f87d8..a5e35b420772 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
-    homepage = "http://net-tools.sourceforge.net/";
+    homepage = "https://sourceforge.net/projects/net-tools/";
     description = "Set of tools for controlling the network subsystem in Linux";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
