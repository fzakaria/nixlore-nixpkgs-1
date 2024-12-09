From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subversion: 1.14.4 -> 1.14.5
Date: Mon, 09 Dec 2024 05:25:41 +0000
Message-ID: <363461.patch.478a79d6cdf6@nixpkgs.nixlore.dev>
In-Reply-To: <363461@nixpkgs.nixlore.dev>
References: <363461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363461/commits/478a79d6cdf608174ee986e52228babf8af49ca2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://svn.apache.org/repos/asf/subversion/trunk/CHANGES
---
 pkgs/applications/version-management/subversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 39966c8c7386..07e10ae81564 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -136,7 +136,7 @@ let
 
 in {
   subversion = common {
-    version = "1.14.4";
-    sha256 = "sha256-ROrRFucuSA8Q8SPJFLtvn4wEFxHAQe16v/G4Y0oZnjw=";
+    version = "1.14.5";
+    sha256 = "sha256-54op53Zri3s1RJfQj3GlVkGrxTZ1zhh1WEeBquNWRKE=";
   };
 }
