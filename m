From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matomo_5: 5.0.2 -> 5.1.0
Date: Fri, 30 Aug 2024 11:07:42 +0000
Message-ID: <338383.patch.d09ca3c2a265@nixpkgs.nixlore.dev>
In-Reply-To: <338383@nixpkgs.nixlore.dev>
References: <338383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338383/commits/d09ca3c2a2653b4cb723e163d95b5305e90f58b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf642a11d355754053ecd990cfd6c72f8d6e60e2)
---
 pkgs/servers/web-apps/matomo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index c9584fb25e35..824a03737baa 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -7,8 +7,8 @@ let
       hash = "sha256-cGnsxfpvt7FyhxFcA2/gWWe7CyanVGZVKtCDES3XLdI=";
     };
     matomo_5 = {
-      version = "5.0.2";
-      hash = "sha256-rLAShJLtzd3HB1Je+P+i8GKWdeklyC2sTnmPR07Md+8=";
+      version = "5.1.0";
+      hash = "sha256-AVfuqVdsEFL2up/8FCxAPlfmOXl+KSGwzCNrkPssoho=";
     };
     matomo-beta = {
       version = "5.0.0";
