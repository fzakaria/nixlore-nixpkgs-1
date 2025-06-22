From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/41] grafana-loki: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 04:59:56 +0000
Message-ID: <418916.patch.87d4264730f6@nixpkgs.nixlore.dev>
In-Reply-To: <418916@nixpkgs.nixlore.dev>
References: <418916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418916/commits/87d4264730f6a2995e5054b3542ef24ad2b7133a
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index 3eddcbf947d8..c31a93d3917a 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -82,6 +82,7 @@ buildGoModule rec {
       globin
       mmahut
       emilylange
+      ryan4yin
     ];
   };
 }
