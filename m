From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] etcd_3_5: add superherointj as maintainer
Date: Fri, 02 May 2025 15:13:29 +0000
Message-ID: <403649.patch.d3cfd651676c@nixpkgs.nixlore.dev>
In-Reply-To: <403649@nixpkgs.nixlore.dev>
References: <403649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403649/commits/d3cfd651676cd5ca160cf18a479427f8ec1bb84c
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/3.5/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/etcd/3.5/default.nix b/pkgs/servers/etcd/3.5/default.nix
index 5fdd4a33382c..e76647dd8acb 100644
--- a/pkgs/servers/etcd/3.5/default.nix
+++ b/pkgs/servers/etcd/3.5/default.nix
@@ -29,7 +29,10 @@ let
     description = "Distributed reliable key-value store for the most critical data of a distributed system";
     license = licenses.asl20;
     homepage = "https://etcd.io/";
-    maintainers = with maintainers; [ offline ];
+    maintainers = with maintainers; [
+      offline
+      superherointj
+    ];
     platforms = platforms.darwin ++ platforms.linux;
   };
 
