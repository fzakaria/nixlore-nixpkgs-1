From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/41] grafana-loki: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:35 +0000
Message-ID: <419017.patch.9db6ff2d1790@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/9db6ff2d1790edab4c289b7624c41da184556fde
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87d4264730f6a2995e5054b3542ef24ad2b7133a)
---
 pkgs/by-name/gr/grafana-loki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index 7e8bab88695d..097cb9a46098 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -83,6 +83,7 @@ buildGoModule rec {
       globin
       mmahut
       emilylange
+      ryan4yin
     ];
   };
 }
