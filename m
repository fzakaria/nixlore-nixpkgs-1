From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluent-icon-theme: 2024-02-25 -> 2025-02-26
Date: Wed, 26 Feb 2025 23:09:50 +0000
Message-ID: <385411.patch.f687def42225@nixpkgs.nixlore.dev>
In-Reply-To: <385411@nixpkgs.nixlore.dev>
References: <385411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385411/commits/f687def42225897c4ed8a55df5569b60f7781918
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluent-icon-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluent-icon-theme/package.nix b/pkgs/by-name/fl/fluent-icon-theme/package.nix
index e21d608496b8..132d87e848fb 100644
--- a/pkgs/by-name/fl/fluent-icon-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-icon-theme/package.nix
@@ -30,13 +30,13 @@ lib.checkListOfEnum "${pname}: available color variants"
   stdenvNoCC.mkDerivation
   rec {
     inherit pname;
-    version = "2024-02-25";
+    version = "2025-02-26";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = pname;
-      rev = version;
-      hash = "sha256-Cadp2+4kBZ74kdD5x0O85FszxvN6/sg6yccxughyX1Q";
+      tag = version;
+      hash = "sha256-nL9hk+H2ees2grBvVULvJs54FlFTXrA7o1STbDDJGhQ=";
     };
 
     nativeBuildInputs = [
