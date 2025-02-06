From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavelog: 1.9.1 -> 2.0
Date: Thu, 06 Feb 2025 21:12:42 +0000
Message-ID: <379915.patch.d4e46952d266@nixpkgs.nixlore.dev>
In-Reply-To: <379915@nixpkgs.nixlore.dev>
References: <379915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379915/commits/d4e46952d2669107dfefc52fd7cf246dd11e1383
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wavelog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
index 5154df57d54b..c7a47eda71dd 100644
--- a/pkgs/by-name/wa/wavelog/package.nix
+++ b/pkgs/by-name/wa/wavelog/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "wavelog";
-  version = "1.9.1";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "wavelog";
     repo = pname;
     tag = version;
-    hash = "sha256-BYCRqb27QWOo74w3O6tfZGEDF3UInsgshsIm9uxOm+8=";
+    hash = "sha256-njolFPtcNzF/AGchJd8BwdJDFPe4+6xgRBi1JKo4r0k=";
   };
 
   installPhase = ''
