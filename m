From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] opentofu: add nickcao to maintainers
Date: Thu, 11 Jan 2024 15:38:08 +0000
Message-ID: <280302.patch.2e38cbfc63cb@nixpkgs.nixlore.dev>
In-Reply-To: <280302@nixpkgs.nixlore.dev>
References: <280302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280302/commits/2e38cbfc63cb6aa50ed2ddecd1751dc341352573
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2a18a7caa184810e161ecf77cd5fbfeabd4b7a2)
---
 pkgs/applications/networking/cluster/opentofu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/opentofu/default.nix b/pkgs/applications/networking/cluster/opentofu/default.nix
index 5f8a6a4e1c7e..ab960b7526ee 100644
--- a/pkgs/applications/networking/cluster/opentofu/default.nix
+++ b/pkgs/applications/networking/cluster/opentofu/default.nix
@@ -58,6 +58,7 @@ let
       license = licenses.mpl20;
       maintainers = with maintainers; [
         gmemstr
+        nickcao
       ];
       mainProgram = "tofu";
     };
