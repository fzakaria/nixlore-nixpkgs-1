From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] akkoma: 3.14.1 -> 3.15.1
Date: Thu, 13 Mar 2025 17:18:48 +0000
Message-ID: <389560.patch.7796c569aa85@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560/commits/7796c569aa85d1ac5a4a7b560ae02c44ff8ccc81
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7dd06fbb0419d313a2e8159ce0372e15de9dc6db)
---
 pkgs/servers/akkoma/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index 7b480f68a413..fbc2ea15d890 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -10,14 +10,14 @@
 
 beamPackages.mixRelease rec {
   pname = "akkoma";
-  version = "3.14.1";
+  version = "3.15.1";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma";
     tag = "v${version}";
-    hash = "sha256-Ygb51jQatdyX/DzJk84X1AEliBGD938f83UnI5OqBPM=";
+    hash = "sha256-6qsqTguEVu9t6dW8c+VAE5Z7D3FbQ0S2ZfAN5qy7Xak=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -26,7 +26,7 @@ beamPackages.mixRelease rec {
   mixFodDeps = beamPackages.fetchMixDeps {
     pname = "mix-deps-${pname}";
     inherit src version;
-    hash = "sha256-nxxryKFBiFmjGQ8n83M7uOp37G9p/sKkUrf7ni8ceaM=";
+    hash = "sha256-nWtY5eohP9pv/vS9FuCh2nlPxLJ2Y4IRmve5in328DU=";
 
     postInstall = ''
       substituteInPlace "$out/http_signatures/mix.exs" \
