From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zk: set main.Version build flag
Date: Tue, 11 Jun 2024 19:44:38 +0000
Message-ID: <319124.patch.5ec3dfe4b933@nixpkgs.nixlore.dev>
In-Reply-To: <319124@nixpkgs.nixlore.dev>
References: <319124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319124/commits/5ec3dfe4b9330b7282249d371a0079871bff7135
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
index f9e318a657b7..a274ca210daf 100644
--- a/pkgs/applications/office/zk/default.nix
+++ b/pkgs/applications/office/zk/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
 
   CGO_ENABLED = 1;
 
-  ldflags = [ "-s" "-w" "-X=main.Build=${version}" ];
+  ldflags = [ "-s" "-w" "-X=main.Build=${version}" "-X=main.Version=${version}"];
 
   tags = [ "fts5" ];
 
