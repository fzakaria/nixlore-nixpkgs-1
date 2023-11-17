From: "netthier" <admin@netthier.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kluctl: add netthier to maintainers
Date: Fri, 17 Nov 2023 12:24:58 +0000
Message-ID: <268103.patch.2a6089156da5@nixpkgs.nixlore.dev>
In-Reply-To: <268103@nixpkgs.nixlore.dev>
References: <268103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268103/commits/2a6089156da55d8cae7a31f1ec9f9274f9044e78
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kluctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
index 2f6939347729..99e311ff3e20 100644
--- a/pkgs/applications/networking/cluster/kluctl/default.nix
+++ b/pkgs/applications/networking/cluster/kluctl/default.nix
@@ -33,6 +33,6 @@ buildGoModule rec {
     description = "The missing glue to put together large Kubernetes deployments";
     homepage = "https://kluctl.io/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ sikmir ];
+    maintainers = with maintainers; [ sikmir netthier ];
   };
 }
