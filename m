From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stevenblack-blocklist: add pandapip1 to maintainers
Date: Fri, 17 Jan 2025 22:25:45 +0000
Message-ID: <374656.patch.a8deaebddde7@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656/commits/a8deaebddde79e1f79eb7a3b0e8617cdfcac8688
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stevenblack-blocklist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
index 4935527ae2fb..5835939f6273 100644
--- a/pkgs/by-name/st/stevenblack-blocklist/package.nix
+++ b/pkgs/by-name/st/stevenblack-blocklist/package.nix
@@ -64,6 +64,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       moni
       Guanran928
       frontear
+      pandapip1
     ];
   };
 })
