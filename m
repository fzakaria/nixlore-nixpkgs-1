From: "Marius Kimmina" <mar.kimmina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cnspec: change license to bsl11
Date: Tue, 02 Jan 2024 09:29:16 +0000
Message-ID: <278237.patch.7b7d9a592c61@nixpkgs.nixlore.dev>
In-Reply-To: <278237@nixpkgs.nixlore.dev>
References: <278237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278237/commits/7b7d9a592c61a38fbfdfb5957dcc285e00a96d3c
X-GitHub-Login: mariuskimmina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cnspec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cnspec/default.nix b/pkgs/tools/security/cnspec/default.nix
index 3156eba3551e..0910d017ac27 100644
--- a/pkgs/tools/security/cnspec/default.nix
+++ b/pkgs/tools/security/cnspec/default.nix
@@ -31,7 +31,7 @@ buildGoModule rec {
     description = "An open source, cloud-native security and policy project";
     homepage = "https://github.com/mondoohq/cnspec";
     changelog = "https://github.com/mondoohq/cnspec/releases/tag/v${version}";
-    license = licenses.mpl20;
+    license = licenses.bsl11;
     maintainers = with maintainers; [ fab ];
   };
 }
