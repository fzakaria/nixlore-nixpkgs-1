From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.plotly: adopt
Date: Thu, 05 Sep 2024 16:24:27 +0000
Message-ID: <339839.patch.40918382dd99@nixpkgs.nixlore.dev>
In-Reply-To: <339839@nixpkgs.nixlore.dev>
References: <339839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339839/commits/40918382dd994b2ece2ad042570031868221d155
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c9867637668f00d0e7f8dac0f3312c525500c9d)
---
 pkgs/development/python-modules/plotly/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index a563ddee8bda..a3a8692ce6c5 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -35,6 +35,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/plotly/plotly.py";
     homepage = "https://plot.ly/python/";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ pandapip1 ];
   };
 }
