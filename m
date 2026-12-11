From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 03:49:50 +0000
Message-ID: <600612.patch.83e50238c095@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612/commits/83e50238c095721f5e23f23a965ec16e05a66bbb
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-lpmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
index dbc77518cce0..5adc9551d746 100644
--- a/pkgs/by-name/in/intel-lpmd/package.nix
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-lpmd";
-  version = "0.1.0-unstable-2026-09-23";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-lpmd";
-    rev = "9bf8b8de3ed11c301817814fef79b3161e6294b6";
-    hash = "sha256-mCR7ZGk79Hnl2zp8ywHSbi5Fk1ofNfsDt2joF61aHko=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3E5HJdUlpTYlB7wlfYVUaeI6xdClYuB+v4BeaATnwDQ=";
   };
 
   strictDeps = true;
