From: "amuckstot30" <157274630+amuckstot30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postmoogle: 0.9.25 -> 0.9.26
Date: Fri, 14 Mar 2025 16:05:47 +0000
Message-ID: <389862.patch.c282ca98de80@nixpkgs.nixlore.dev>
In-Reply-To: <389862@nixpkgs.nixlore.dev>
References: <389862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389862/commits/c282ca98de8089eca3af0299e70b95c5d44612d2
X-GitHub-Login: amuckstot30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postmoogle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postmoogle/package.nix b/pkgs/by-name/po/postmoogle/package.nix
index cb983f7325f3..0f079334385e 100644
--- a/pkgs/by-name/po/postmoogle/package.nix
+++ b/pkgs/by-name/po/postmoogle/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "postmoogle";
-  version = "0.9.25";
+  version = "0.9.26";
 
   src = fetchFromGitHub {
     owner = "etkecc";
     repo = "postmoogle";
     tag = "v${version}";
-    hash = "sha256-Pn+IHqHvKo1936Pw8WI2IhporIy/sIvh8PAUt0y5niU=";
+    hash = "sha256-nbkPwHMQTadflHE8q525cB4cgVNxldOMBi4Kwrp52rE=";
   };
 
   tags = [
