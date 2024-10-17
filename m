From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot: 1.5.8 -> 1.5.9
Date: Thu, 17 Oct 2024 14:26:00 +0000
Message-ID: <349292.patch.31f217fbfe44@nixpkgs.nixlore.dev>
In-Reply-To: <349292@nixpkgs.nixlore.dev>
References: <349292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349292/commits/31f217fbfe4431dda1ca96209d30b9bdbe33f4f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index 89c986323b1e..7d1b6d502d17 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule rec {
   pname = "coroot";
-  version = "1.5.8";
+  version = "1.5.9";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot";
     rev = "v${version}";
-    hash = "sha256-c8i+JtmUzq8lsRU8NpR4p1EXtIljYs1uZAq3O5fMqa4=";
+    hash = "sha256-z6eD+qAdwu7DoyKTlAQqucdWRtT+h4qCPt0eTQceYXw=";
   };
   # github.com/grafana/pyroscope-go/godeltaprof 0.1.6 is broken on go 1.23
   # use patch from https://github.com/coroot/coroot/pull/357 until it gets fixed
