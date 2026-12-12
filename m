From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lifeograph: 3.1.4 -> 3.1.5
Date: Sat, 12 Dec 2026 03:15:34 +0000
Message-ID: <601147.patch.72f3a6e61adf@nixpkgs.nixlore.dev>
In-Reply-To: <601147@nixpkgs.nixlore.dev>
References: <601147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601147/commits/72f3a6e61adfa4d3da97ab4816d7054db709a254
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lifeograph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
index 8577473d575e..cd025407a938 100644
--- a/pkgs/by-name/li/lifeograph/package.nix
+++ b/pkgs/by-name/li/lifeograph/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lifeograph";
-  version = "3.1.4";
+  version = "3.1.5";
 
   src = fetchFromGitLab {
     owner = "bilheps";
     repo = "lifeograph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tsvuc6s8D45WKCTWSqRBIVu1zOjx43edBlAw/TLOGV0=";
+    hash = "sha256-mE3NQOQcP0yLSMcnAiyhvaw1xrqg/7eETWZFB8+BKvs=";
   };
 
   nativeBuildInputs = [
