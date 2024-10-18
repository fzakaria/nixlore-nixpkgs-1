From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mimir: add adamcstephens to maintainers
Date: Fri, 18 Oct 2024 14:11:45 +0000
Message-ID: <349544.patch.f1fd37250269@nixpkgs.nixlore.dev>
In-Reply-To: <349544@nixpkgs.nixlore.dev>
References: <349544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349544/commits/f1fd37250269d1b35b4351405dd4f2d32ebec59c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimir/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index 521224bb7c22..82b6c120b5cd 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -51,6 +51,6 @@ buildGoModule rec {
       "Grafana Mimir provides horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. ";
     homepage = "https://github.com/grafana/mimir";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ happysalada bryanhonof ];
+    maintainers = with maintainers; [ happysalada bryanhonof adamcstephens ];
   };
 }
