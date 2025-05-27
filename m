From: "Daniel Sampliner" <samplinerD@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] skawarePackages.s6-portable-utils-man-pages: 2.3.0.2.2 -> 2.3.0.4.1
Date: Tue, 27 May 2025 22:47:27 +0000
Message-ID: <411560.patch.b8a819f8173b@nixpkgs.nixlore.dev>
In-Reply-To: <411560@nixpkgs.nixlore.dev>
References: <411560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411560/commits/b8a819f8173b334375566f0329004f525dd66c5c
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../skaware-packages/s6-portable-utils/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-portable-utils/default.nix b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
index d6afdac66111..d19cec4b1e73 100644
--- a/pkgs/development/skaware-packages/s6-portable-utils/default.nix
+++ b/pkgs/development/skaware-packages/s6-portable-utils/default.nix
@@ -11,8 +11,8 @@ skawarePackages.buildPackage {
 
   manpages = skawarePackages.buildManPages {
     pname = "s6-portable-utils-man-pages";
-    version = "2.3.0.2.2";
-    sha256 = "0zbxr6jqrx53z1gzfr31nm78wjfmyjvjx7216l527nxl9zn8nnv1";
+    version = "2.3.0.4.1";
+    sha256 = "sha256-LbXa+fecxYyFdVmEHT8ch4Y8Pf1YIyd9Gia3zujxUgs=";
     description = "Port of the documentation for the s6-portable-utils suite to mdoc";
     maintainers = [ lib.maintainers.somasis ];
   };
