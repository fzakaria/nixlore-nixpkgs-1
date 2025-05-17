From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-solaredge-exporter: fix src hash
Date: Sat, 17 May 2025 21:27:05 +0000
Message-ID: <408152.patch.5740ac236648@nixpkgs.nixlore.dev>
In-Reply-To: <408152@nixpkgs.nixlore.dev>
References: <408152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408152/commits/5740ac23664890e8572c2766039a4afd3175896b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6dd7fe686beb9bd62a92d7e6d13191187e5c825f)
---
 pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix b/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
index 19afd4b89996..8e7913871c85 100644
--- a/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-solaredge-exporter/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
     owner = "paepckehh";
     repo = "solaredge_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Aw6rMXE0jgqdUScQcFplNnpglwl13BRdTEN1gMQJSd0=";
+    hash = "sha256-vo0WaiigwjSEA+wEUs8Wdko+UHq5OXXcVcfgna/QVHE=";
   };
 
   ldflags = [
