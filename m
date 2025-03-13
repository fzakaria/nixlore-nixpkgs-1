From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] akkoma: use tag attribute for fetchFromGitea
Date: Thu, 13 Mar 2025 17:18:37 +0000
Message-ID: <389560.patch.19593525cac6@nixpkgs.nixlore.dev>
In-Reply-To: <389560@nixpkgs.nixlore.dev>
References: <389560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389560/commits/19593525cac6144589310b8ee0656f7b0c2036a7
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 10ddfffcc3094aaca5852b7949077c3ef9214a95)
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
 
