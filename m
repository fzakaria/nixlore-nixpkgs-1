From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-skk-jisyo: 0-unstable-2024-07-27 -> 0-unstable-2024-10-12
Date: Mon, 21 Oct 2024 08:55:11 +0000
Message-ID: <350192.patch.7eb09a2082c0@nixpkgs.nixlore.dev>
In-Reply-To: <350192@nixpkgs.nixlore.dev>
References: <350192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350192/commits/7eb09a2082c07f2f3e388f3abe785ba157a9d286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix b/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
index 264490ad6126..41852d7a2150 100644
--- a/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-skk-jisyo/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-skk-jisyo";
-  version = "0-unstable-2024-07-27";
+  version = "0-unstable-2024-10-12";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-skk-jisyo";
-    rev = "7300f19e6a3f27334ed7af64589de8782549a13f";
-    hash = "sha256-LJ1rP+uyh8K3IWCgKMDYt0EwEDiQqQL+wBdQCFbZM/k=";
+    rev = "f34f5801b1f29cff34633e4a03b887702f98ed54";
+    hash = "sha256-W5ZZDSKvN5fLsFyrEKGMQl/S4q9WGLmewPqofztOPe0=";
   };
 
   installPhase = ''
