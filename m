From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracelinks: 1.0.1 -> 1.0.2
Date: Tue, 04 Mar 2025 08:22:34 +0000
Message-ID: <386943.patch.335757b40684@nixpkgs.nixlore.dev>
In-Reply-To: <386943@nixpkgs.nixlore.dev>
References: <386943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386943/commits/335757b406848996c7771254b6a29a44b604dffa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracelinks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tracelinks/package.nix b/pkgs/by-name/tr/tracelinks/package.nix
index f3e413b87f0c..4fb898a38786 100644
--- a/pkgs/by-name/tr/tracelinks/package.nix
+++ b/pkgs/by-name/tr/tracelinks/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tracelinks";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "flox";
     repo = "tracelinks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GftF2s2eRrkfzw2NpzTZ6Uhehcg2tMSOcsjHJssQJzU=";
+    hash = "sha256-sGC1TdcugitMgafnCZGpwYPqWioX+fRl2ZqDZE9levY=";
   };
 
   makeFlags = [
