From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] akkoma: use tag attribute for fetchFromGitea
Date: Tue, 11 Feb 2025 15:40:06 +0000
Message-ID: <381201.patch.10ddfffcc309@nixpkgs.nixlore.dev>
In-Reply-To: <381201@nixpkgs.nixlore.dev>
References: <381201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381201/commits/10ddfffcc3094aaca5852b7949077c3ef9214a95
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index 4c12179bfae3..706af29f418f 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -16,7 +16,7 @@ beamPackages.mixRelease rec {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-Ygb51jQatdyX/DzJk84X1AEliBGD938f83UnI5OqBPM=";
   };
 
