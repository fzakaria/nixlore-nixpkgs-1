From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] surelog: 1.84-unstable-2024-11-09 -> 1.84-unstable-2024-12-06
Date: Sun, 02 Feb 2025 21:33:22 +0000
Message-ID: <378939.patch.063975120723@nixpkgs.nixlore.dev>
In-Reply-To: <378939@nixpkgs.nixlore.dev>
References: <378939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378939/commits/063975120723d08af0ebf8e935a2e9b64b34f88b
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surelog/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surelog/package.nix b/pkgs/by-name/su/surelog/package.nix
index 75511f68e846..f7c9cb8d8e92 100644
--- a/pkgs/by-name/su/surelog/package.nix
+++ b/pkgs/by-name/su/surelog/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "surelog";
-  version = "1.84-unstable-2024-11-09";
+  version = "1.84-unstable-2024-12-06";
 
   src = fetchFromGitHub {
     owner = "chipsalliance";
     repo = "surelog";
     # Once we're back on a stable tag, use "v$(finalAttrs.version}" below.
-    rev = "da88163a02dbc16f1af3514f281b93941d371ad9";
-    hash = "sha256-TIwXIMcDImZjCIiXwvT2MhukArgrWCgOf2AOvkG/55g=";
+    rev = "298a9cddc672cce7f25ec352f9f8f36f5b23aa4e";
+    hash = "sha256-Qv4dosj2dwakNCcvu483ZMuw+LlYs4fhZTULszERLSI=";
     fetchSubmodules = false; # we use all dependencies from nix
   };
 
