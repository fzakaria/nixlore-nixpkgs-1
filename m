From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-source-switcher: 0.4.1 -> 0.4.3
Date: Sat, 22 Feb 2025 15:20:34 +0000
Message-ID: <384270.patch.28eb7c57ab72@nixpkgs.nixlore.dev>
In-Reply-To: <384270@nixpkgs.nixlore.dev>
References: <384270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384270/commits/28eb7c57ab72a3f6e8658f3917d6a94d6c653c2c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-source-switcher.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
index e8bc60593fff..9226d488536d 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "obs-source-switcher";
-  version = "0.4.1";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-source-switcher";
-    rev = "8babf207d140e52114b6db63d98749d7a0a2758b";
-    hash = "sha256-J/NdIGsSXCtSOGF72pJZqqN5Y73eJfrA72LgZcTlP5o=";
+    rev = "b229f40faceb0bb39cea41ce0ce2f2f236c0cbd1";
+    hash = "sha256-5io2uMvPdHQAWFDqLyXLC6nxTEjkrk8v4v8XwGsPF7U=";
   };
 
   nativeBuildInputs = [ cmake ];
