From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphw00f: 1.1.18 -> 1.1.19
Date: Thu, 12 Dec 2024 09:43:48 +0000
Message-ID: <364525.patch.f5bfe927a934@nixpkgs.nixlore.dev>
In-Reply-To: <364525@nixpkgs.nixlore.dev>
References: <364525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364525/commits/f5bfe927a93497fa98abf1a028c4e7fda1e20a19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/graphw00f/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/graphw00f/package.nix b/pkgs/by-name/gr/graphw00f/package.nix
index bb5b3a36d56d..f77d33c1540e 100644
--- a/pkgs/by-name/gr/graphw00f/package.nix
+++ b/pkgs/by-name/gr/graphw00f/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "graphw00f";
-  version = "1.1.18";
+  version = "1.1.19";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "dolevf";
     repo = "graphw00f";
-    rev = "refs/tags/${version}";
-    hash = "sha256-gM6I3TLCuVKO1dTHl2jrXtmLOv29pTqrV18nGW5TYFY=";
+    tag = version;
+    hash = "sha256-w2iVgs3WnEYCiCfwxB/HcwNRoWTlLfVJIzfp1VbrQXA=";
   };
 
   dependencies = with python3.pkgs; [ requests ];
