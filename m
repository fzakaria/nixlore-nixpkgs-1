From: "modulitos" <modulitos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayrbar: 0.4.0 -> 0.4.2
Date: Sun, 24 Nov 2024 08:30:31 +0000
Message-ID: <358643.patch.cbe0d6722726@nixpkgs.nixlore.dev>
In-Reply-To: <358643@nixpkgs.nixlore.dev>
References: <358643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358643/commits/cbe0d672272693bdec77f9930c6740e9a57a3be2
X-GitHub-Login: modulitos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayrbar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swayrbar/package.nix b/pkgs/by-name/sw/swayrbar/package.nix
index caf81c055bb6..00a668c71174 100644
--- a/pkgs/by-name/sw/swayrbar/package.nix
+++ b/pkgs/by-name/sw/swayrbar/package.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "swayrbar";
-  version = "0.4.0";
+  version = "0.4.2";
 
   src = fetchFromSourcehut {
     owner = "~tsdh";
     repo = "swayr";
     rev = "swayrbar-${version}";
-    sha256 = "sha256-mMcY5TatVHSAsB1E9rcpMh4/yX7j6alZX6ed0yVHFn4=";
+    sha256 = "sha256-qfk4yqJkqTiFKFZXCVPPZM0g0/+A8d8fDeat9ZsfokI=";
   };
 
-  cargoHash = "sha256-fr4hzKDU1n/nSn1Sn7SoI/ZMYm7VU884Rl3Vx+aXInY=";
+  cargoHash = "sha256-+YhBwQWDxjS8yAS/+uX7I72qNad9N/xQCVr4QHp+kyw=";
 
   # don't build swayr
   buildAndTestSubdir = pname;
