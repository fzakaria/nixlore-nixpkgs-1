From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/50] miniflux: unpin go
Date: Wed, 19 Feb 2025 09:48:17 +0000
Message-ID: <383299.patch.ed0d9796b60b@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/ed0d9796b60b8ee114c470f5852d46b3dc5d175a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 962897c0d209..f66051aaeda5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11545,9 +11545,7 @@ with pkgs;
   mssql_jdbc = callPackage ../servers/sql/mssql/jdbc { };
   jtds_jdbc = callPackage ../servers/sql/mssql/jdbc/jtds.nix { };
 
-  miniflux = callPackage ../by-name/mi/miniflux/package.nix {
-    buildGoModule = buildGo123Module;
-  };
+  miniflux = callPackage ../by-name/mi/miniflux/package.nix { };
 
   inherit (callPackage ../servers/mir { })
     mir
