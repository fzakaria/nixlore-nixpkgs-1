From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mydumper: 0.17.1-1 -> 0.17.2-2
Date: Tue, 14 Jan 2025 09:48:44 +0000
Message-ID: <373684.patch.97a43b3be95e@nixpkgs.nixlore.dev>
In-Reply-To: <373684@nixpkgs.nixlore.dev>
References: <373684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373684/commits/97a43b3be95e29420df8ce6157e7d38e671ba2fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mydumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index ed5c58ef4d58..d5b9b5b69a1d 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mydumper";
-  version = "0.17.1-1";
+  version = "0.17.2-2";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-PidivIe9zzLeRpn9ECfF6qVmkP/Xd+6kIYQXo64V9fM=";
+    hash = "sha256-ZXBbsAP5QVASnSr3Ecx1h7GHzAZoQhyyoB5xq42v8h0=";
     # as of mydumper v0.16.5-1, mydumper extracted its docs into a submodule
     fetchSubmodules = true;
   };
