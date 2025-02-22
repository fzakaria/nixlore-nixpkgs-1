From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libpinyin: 2.8.1 -> 2.10.0
Date: Sat, 22 Feb 2025 03:38:37 +0000
Message-ID: <384138.patch.025bf36f2549@nixpkgs.nixlore.dev>
In-Reply-To: <384138@nixpkgs.nixlore.dev>
References: <384138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384138/commits/025bf36f2549a32178889cc62f793f7c1f92bdac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpinyin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libpinyin/package.nix b/pkgs/by-name/li/libpinyin/package.nix
index 16a553146144..beec0a4a8cd5 100644
--- a/pkgs/by-name/li/libpinyin/package.nix
+++ b/pkgs/by-name/li/libpinyin/package.nix
@@ -11,19 +11,19 @@
 
 let
   modelData = fetchurl {
-    url = "mirror://sourceforge/libpinyin/models/model19.text.tar.gz";
-    sha256 = "02zml6m8sj5q97ibpvaj9s9yz3gfj0jnjrfhkn02qv4nwm72lhjn";
+    url = "mirror://sourceforge/libpinyin/models/model20.text.tar.gz";
+    hash = "sha256-WcaOidQ/+F9aMJSJSZy83igtKwS9kYiHNIhLfe/LEVU=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "libpinyin";
-  version = "2.8.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "libpinyin";
     repo = "libpinyin";
     tag = version;
-    hash = "sha256-3+CBbjCaY0Ubyphf0uCfYvF2rtc9fF1eEAM1doonjHg=";
+    hash = "sha256-WUC1l+8q4TYDVbKwwk9lG5Wc5DM52BaZefcre0WQoBE=";
   };
 
   postUnpack = ''
