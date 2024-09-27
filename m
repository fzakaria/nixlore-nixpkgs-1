From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pprof: 0-unstable-2024-07-10 -> 0-unstable-2024-09-25
Date: Fri, 27 Sep 2024 03:21:08 +0000
Message-ID: <344785.patch.1fa3315ea1cf@nixpkgs.nixlore.dev>
In-Reply-To: <344785@nixpkgs.nixlore.dev>
References: <344785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344785/commits/1fa3315ea1cf1113192474da151e16dcb5feaacf
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/profiling/pprof/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/profiling/pprof/default.nix b/pkgs/development/tools/profiling/pprof/default.nix
index 24851fc6763b..11dbc8595f18 100644
--- a/pkgs/development/tools/profiling/pprof/default.nix
+++ b/pkgs/development/tools/profiling/pprof/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "pprof";
-  version = "0-unstable-2024-07-10";
+  version = "0-unstable-2024-09-25";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "pprof";
-    rev = "f6c9dda6c6da638264f96f1097bce50fd82b4927";
-    hash = "sha256-jxPl3e9aYRWyR7vkz+15aZiG331WnrNkMW8vwbcldfY=";
+    rev = "fa3061bff0bcf0d611f07dbdba73665bd2bbac97";
+    hash = "sha256-wUHCbgmJI3YTettVVrLnRPIexaHuAQDmbnHXPTLBBYM=";
   };
 
   postPatch = ''
