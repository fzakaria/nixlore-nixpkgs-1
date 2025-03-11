From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envsubst: 1.4.2 -> 1.4.3
Date: Tue, 11 Mar 2025 19:06:08 +0000
Message-ID: <389051.patch.e9aa87da3a45@nixpkgs.nixlore.dev>
In-Reply-To: <389051@nixpkgs.nixlore.dev>
References: <389051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389051/commits/e9aa87da3a45682f988f7179996db6acb76b7e9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envsubst/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/envsubst/package.nix b/pkgs/by-name/en/envsubst/package.nix
index ddd786cc5ce9..d439da5e3437 100644
--- a/pkgs/by-name/en/envsubst/package.nix
+++ b/pkgs/by-name/en/envsubst/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "envsubst";
-  version = "1.4.2";
+  version = "1.4.3";
 
   src = fetchFromGitHub {
     owner = "a8m";
     repo = "envsubst";
     rev = "v${version}";
-    sha256 = "sha256-gfzqf/CXSwGXBK5VHJnepFZ1wB3WElpEp6ra9JI4WtY=";
+    sha256 = "sha256-eByxrLf/F8Ih8v+0TunghF4m42TLPeRRFnqN3Ib6e14=";
   };
 
-  vendorHash = "sha256-L0MbABgUniuI5NXc4ffBUsQRI716W/FiH38bGthpXzI=";
+  vendorHash = null;
 
   postInstall = ''
     install -Dm444 -t $out/share/doc/envsubst LICENSE *.md
