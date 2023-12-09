From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] decent-sampler: init at 1.9.4
Date: Sat, 09 Dec 2023 03:34:44 +0000
Message-ID: <273058.patch.76b090e94cc2@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/76b090e94cc2d34359b96f664081d87b1a99c11a
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index be6137ef2731..303ca231f299 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.9.8";
+  version = "1.9.4";
 
   decent-sampler = stdenv.mkDerivation {
     inherit pname version;
@@ -18,9 +18,7 @@ let
     src = fetchzip {
       # dropbox link: https://www.dropbox.com/sh/dwyry6xpy5uut07/AABBJ84bjTTSQWzXGG5TOQpfa\
 
-      # there is a strange conflict between 1.9.8 url and 1.9.4
-      # but 1.9.4 downloads 1.9.8 version anyway...
-      url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-1.9.4-Linux-Static-x86_64.tar.gz";
+      url = "https://archive.org/download/decent-sampler-linux-static-download-mirror/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
       sha256 = "sha256-O/0R70tZOmSGgth6nzt4zPiJr1P8890uzk8PiQGnC6M=";
     };
 
