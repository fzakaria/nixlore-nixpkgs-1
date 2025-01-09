From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsarctl: 4.0.1.1 -> 3.3.2.7
Date: Thu, 09 Jan 2025 08:22:33 +0000
Message-ID: <372311.patch.5acba585f3d9@nixpkgs.nixlore.dev>
In-Reply-To: <372311@nixpkgs.nixlore.dev>
References: <372311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372311/commits/5acba585f3d9529d291f3c04d0db0a29746e10e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulsarctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulsarctl/package.nix b/pkgs/by-name/pu/pulsarctl/package.nix
index 7743457a21dd..7bf875743d5d 100644
--- a/pkgs/by-name/pu/pulsarctl/package.nix
+++ b/pkgs/by-name/pu/pulsarctl/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "pulsarctl";
-  version = "4.0.1.1";
+  version = "3.3.2.7";
 
   src = fetchFromGitHub {
     owner = "streamnative";
     repo = "pulsarctl";
     rev = "v${version}";
-    hash = "sha256-AwV+B4B/Jsa1UAWy90FzTwTdpA5GZvnsAk+F+Kxx5Xk=";
+    hash = "sha256-jotsQPnbPDGBM41TEgXaiYttXzSlCw6QPMIjoBy+USc=";
   };
 
-  vendorHash = "sha256-wNUTJn7Ar+GlePEhdr6xeolAiltJdAoIs5o5uDo8Ibs=";
+  vendorHash = "sha256-4Z8ITsiBjG6HZ5ChjkuiFHlr2+HhyLqGtQ7t7L0cpzc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
