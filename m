From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediamtx: 1.2.0 -> 1.2.1
Date: Tue, 31 Oct 2023 21:07:03 +0000
Message-ID: <264663.patch.b495fa3ec302@nixpkgs.nixlore.dev>
In-Reply-To: <264663@nixpkgs.nixlore.dev>
References: <264663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264663/commits/b495fa3ec302edd08f101064b9a671005ebabf10
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mediamtx/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mediamtx/default.nix b/pkgs/servers/mediamtx/default.nix
index 10143c60ee58..208eacba4232 100644
--- a/pkgs/servers/mediamtx/default.nix
+++ b/pkgs/servers/mediamtx/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "mediamtx";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "bluenviron";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-7kEwP9ohDtFaA1J+IYEspwJ208tFN2es/ubCmBYlEuA=";
+    hash = "sha256-7ZKVj9FYnQ8dkut/A9L/nHAOUvNJCUVDOAJH4VtFXNw=";
   };
 
-  vendorHash = "sha256-fcDyXWy/MzDIvJYfzZZyYLfYkl9tGpyeOsTT2zHxobI=";
+  vendorHash = "sha256-hIQbRl/dxwmWKGH5IgHr+hTlNbVP+PYJM9T1CgfRfI8=";
 
   # Tests need docker
   doCheck = false;
