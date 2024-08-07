From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] surelog: 1.83 -> 1.84
Date: Wed, 07 Aug 2024 09:47:05 +0000
Message-ID: <332963.patch.dad42b40ce36@nixpkgs.nixlore.dev>
In-Reply-To: <332963@nixpkgs.nixlore.dev>
References: <332963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332963/commits/dad42b40ce36a8473925db48a3a693a7ea2ebb35
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index 0d795611b95a..5c214f161990 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "surelog";
-  version = "1.83";
+  version = "1.84";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "surelog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-V4LmW4ca6KfugOu0XnGwutRqWR/9K6ESokHOB2yAVag=";
+    hash = "sha256-qCLL/m9Bj1QcdXfvi7aGJbZMzOw/HA9SDQPPYzqOR9E=";
     fetchSubmodules = false;  # we use all dependencies from nix
   };
 
