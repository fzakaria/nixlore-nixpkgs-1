From: =?utf-8?q?G=C3=BCrkan?= <gitoperations@gurkan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krohnkite: 0.8.2 -> 0.9.7
Date: Fri, 05 Jul 2024 21:06:38 +0000
Message-ID: <324903.patch.b887e0e4d46f@nixpkgs.nixlore.dev>
In-Reply-To: <324903@nixpkgs.nixlore.dev>
References: <324903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324903/commits/b887e0e4d46ffa369c06fe5a34994a13de8ba9b1
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix
index b55c34c4d248..4c4c7bb13f3c 100644
--- a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix
+++ b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix
@@ -9,13 +9,13 @@
 
 mkDerivation rec {
   pname = "krohnkite";
-  version = "0.8.2";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
-    owner = "esjeon";
+    owner = "anametologin";
     repo = "krohnkite";
-    rev = "v${version}";
-    hash = "sha256-HZCD5884pHuHey+d+HRx/F/Sp1b6ZUy7MdqqZ08H0lU=";
+    rev = version;
+    hash = "sha256-8A3zW5tK8jK9fSxYx28b8uXGsvxEoUYybU0GaMD2LNw=";
   };
 
   buildInputs = [
