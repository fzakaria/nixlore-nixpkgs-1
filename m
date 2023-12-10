From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-camo: 2.4.5 -> 2.4.7
Date: Sun, 10 Dec 2023 16:29:47 +0000
Message-ID: <273380.patch.426ddfa52f80@nixpkgs.nixlore.dev>
In-Reply-To: <273380@nixpkgs.nixlore.dev>
References: <273380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273380/commits/426ddfa52f803092e8af61fb620dc3ceed732775
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-camo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-camo/package.nix b/pkgs/by-name/go/go-camo/package.nix
index 69dccb00318c..6ad54eeb0066 100644
--- a/pkgs/by-name/go/go-camo/package.nix
+++ b/pkgs/by-name/go/go-camo/package.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "go-camo";
-  version = "2.4.5";
+  version = "2.4.7";
 
   src = fetchFromGitHub {
     owner = "cactus";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-qELWl8kWQzgwQ8Mwp7MAxlYhHV6Us3kTuMjKVwJjZFs=";
+    sha256 = "sha256-JhxQMtyzPvqCYRw1Zl81J0qKOkMZU0vh4OcD9+Q39ZI=";
   };
 
-  vendorHash = "sha256-PF7WqA3hdV+eFu++eoCo1m2m4o92vUtArH0uS+rjxGU=";
+  vendorHash = "sha256-4QhCIN92Q5MCsvNVGGVgwRUK3yFSpWRZmq7BoWwcAbA=";
 
   ldflags = [ "-s" "-w" "-X=main.ServerVersion=${version}" ];
 
