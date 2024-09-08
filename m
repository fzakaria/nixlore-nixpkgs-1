From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: 0.45.24 -> 0.46.04
Date: Sun, 08 Sep 2024 13:06:27 +0000
Message-ID: <340513.patch.e5f933ad7a28@nixpkgs.nixlore.dev>
In-Reply-To: <340513@nixpkgs.nixlore.dev>
References: <340513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340513/commits/e5f933ad7a28094d940f3f11045cffaaed4b185b
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/changedetection-io/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/changedetection-io/default.nix b/pkgs/servers/web-apps/changedetection-io/default.nix
index 3ddc34fd95a3..b87d71867d41 100644
--- a/pkgs/servers/web-apps/changedetection-io/default.nix
+++ b/pkgs/servers/web-apps/changedetection-io/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "changedetection-io";
-  version = "0.45.24";
+  version = "0.46.04";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
     rev = "refs/tags/${version}";
-    hash = "sha256-VltrcTbX95agV9JGV2KYGeZ6iUlgzrOsjShsUpiGfes=";
+    hash = "sha256-V1nGVURA4nksDX0kXxfPbO/rB0nmECqpfysenpzcfZs=";
   };
 
   postPatch = ''
@@ -30,6 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     apprise
     beautifulsoup4
     brotli
+    babel
     chardet
     cryptography
     dnspython
