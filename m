From: "Kalle Fagerberg" <kalle.f8+github@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecolor: 0.4.0 -> 0.5.0
Date: Mon, 13 Jan 2025 18:24:50 +0000
Message-ID: <373515.patch.748aaf41aad8@nixpkgs.nixlore.dev>
In-Reply-To: <373515@nixpkgs.nixlore.dev>
References: <373515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373515/commits/748aaf41aad8f9a7336c0d2d236f7998730248f3
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecolor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kubecolor/package.nix b/pkgs/by-name/ku/kubecolor/package.nix
index 124724c7a3db..56f75358792d 100644
--- a/pkgs/by-name/ku/kubecolor/package.nix
+++ b/pkgs/by-name/ku/kubecolor/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "kubecolor";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "kubecolor";
+    repo = "kubecolor";
     rev = "v${version}";
-    sha256 = "sha256-jOFeTAfV7X8+z+DBOBOFVcspxZ8QssKFWRGK9HnqBO0=";
+    sha256 = "sha256-Q3Bl1ejuSpiMpQgiqKa2x/g02hNx326GM2MIDoi7q7o=";
   };
 
-  vendorHash = "sha256-b99HAM1vsncq9Q5XJiHZHyv7bjQs6GGyNAMONmGpxms=";
+  vendorHash = "sha256-SWJbJ/zr9ygZYUuH8QNvgmUXdxb/3OViai48CFmWmXw=";
 
   ldflags = [
     "-s"
