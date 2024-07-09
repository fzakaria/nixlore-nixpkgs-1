From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] azure-cli: add stridtech team as maintainer
Date: Tue, 09 Jul 2024 21:05:54 +0000
Message-ID: <325937.patch.459d0ae44ce6@nixpkgs.nixlore.dev>
In-Reply-To: <325937@nixpkgs.nixlore.dev>
References: <325937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325937/commits/459d0ae44ce6169235a0cd03774df2714beb5629
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 092462776607..a823d69e2ab5 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -441,7 +441,7 @@ py.pkgs.toPythonApplication (
       sourceProvenance = [ sourceTypes.fromSource ];
       license = licenses.mit;
       mainProgram = "az";
-      maintainers = with maintainers; [ katexochen ];
+      maintainers = with maintainers; [ katexochen ] ++ lib.teams.stridtech.members;
       platforms = platforms.all;
     };
   }
