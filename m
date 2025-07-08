From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathura: 0.5.11 -> 0.5.12
Date: Tue, 08 Jul 2025 22:04:25 +0000
Message-ID: <423635.patch.627a4a4a493c@nixpkgs.nixlore.dev>
In-Reply-To: <423635@nixpkgs.nixlore.dev>
References: <423635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423635/commits/627a4a4a493c2658dac5b094393a8ced53a93a9b
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 3ca3f6b8655a..b6de5c2eec01 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura";
-  version = "0.5.11";
+  version = "0.5.12";
 
   src = fetchurl {
     url = "https://pwmt.org/projects/zathura/download/zathura-${finalAttrs.version}.tar.xz";
-    hash = "sha256-VEWKmZivD7j67y6TSoESe75LeQyG3NLIuPMjZfPRtTw=";
+    hash = "sha256-6Ehw+/lrdmuCJKPzps58z6Nu+jtpGcyKL792XqTf5HY=";
   };
 
   outputs = [
