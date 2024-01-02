From: "Marius Kimmina" <mar.kimmina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cnspec: add myself as a maintainer of the package
Date: Tue, 02 Jan 2024 09:29:17 +0000
Message-ID: <278237.patch.d920a0d5a0d7@nixpkgs.nixlore.dev>
In-Reply-To: <278237@nixpkgs.nixlore.dev>
References: <278237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278237/commits/d920a0d5a0d72ab817bf722b8b514d2ed84352e2
X-GitHub-Login: mariuskimmina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cnspec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cnspec/default.nix b/pkgs/tools/security/cnspec/default.nix
index 0910d017ac27..05db14802f77 100644
--- a/pkgs/tools/security/cnspec/default.nix
+++ b/pkgs/tools/security/cnspec/default.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     homepage = "https://github.com/mondoohq/cnspec";
     changelog = "https://github.com/mondoohq/cnspec/releases/tag/v${version}";
     license = licenses.bsl11;
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [ fab mariuskimmina ];
   };
 }
