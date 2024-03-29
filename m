From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] httping: add anthonyroussel to maintainers
Date: Fri, 29 Mar 2024 22:40:12 +0000
Message-ID: <300106.patch.8e6c03f300aa@nixpkgs.nixlore.dev>
In-Reply-To: <300106@nixpkgs.nixlore.dev>
References: <300106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300106/commits/8e6c03f300aab9ba972e8fee155de471bb33a94f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httping/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/httping/package.nix b/pkgs/by-name/ht/httping/package.nix
index 1d781a7cd653..85fcc843ef0f 100644
--- a/pkgs/by-name/ht/httping/package.nix
+++ b/pkgs/by-name/ht/httping/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       latency of the webserver + network. It supports IPv6.
     '';
     mainProgram = "httping";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.anthonyroussel ];
     platforms = lib.platforms.linux;
   };
 })
