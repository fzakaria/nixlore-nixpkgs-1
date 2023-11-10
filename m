From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glaxnimate: 0.5.1 -> 0.5.2
Date: Fri, 10 Nov 2023 13:59:49 +0000
Message-ID: <266671.patch.5801ae231075@nixpkgs.nixlore.dev>
In-Reply-To: <266671@nixpkgs.nixlore.dev>
References: <266671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266671/commits/5801ae2310752262e4d7c11adf6e6e2354a6f872
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/mattbas/glaxnimate/-/releases/0.5.2
---
 pkgs/applications/video/glaxnimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index 0878c2f1ed59..17dd5cd052d2 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "glaxnimate";
-  version = "0.5.1";
+  version = "0.5.2";
 
   src = fetchFromGitLab {
     owner = "mattbas";
     repo = "${pname}";
     rev = version;
-    sha256 = "G4ykcOvXXnVIQZUYpRIrALtDSsGqxMvDtcmobjjtlKw=";
+    hash = "sha256-ueZSyKvYPArDdrQSKtYWEd0uoXXDOWqhpJZu8ZY1IUk=";
     fetchSubmodules = true;
   };
 
