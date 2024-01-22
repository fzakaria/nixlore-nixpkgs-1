From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kluctl: 2.22.1 -> 2.23.3
Date: Mon, 22 Jan 2024 01:37:50 +0000
Message-ID: <282750.patch.b6825a7a7c2c@nixpkgs.nixlore.dev>
In-Reply-To: <282750@nixpkgs.nixlore.dev>
References: <282750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282750/commits/b6825a7a7c2c7b038271553cec0f705142e1c850
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kluctl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kluctl/default.nix b/pkgs/applications/networking/cluster/kluctl/default.nix
index 99e311ff3e20..2cd649998ce6 100644
--- a/pkgs/applications/networking/cluster/kluctl/default.nix
+++ b/pkgs/applications/networking/cluster/kluctl/default.nix
@@ -2,18 +2,18 @@
 
 buildGoModule rec {
   pname = "kluctl";
-  version = "2.22.1";
+  version = "2.23.3";
 
   src = fetchFromGitHub {
     owner = "kluctl";
     repo = "kluctl";
     rev = "v${version}";
-    hash = "sha256-s7ADEWy3wx2hGeJzfXPVSBv+bAOoOQPsF75Sq02T/AI=";
+    hash = "sha256-VM6nGSR8GsKGv+/IzbiitV+rQ4m5MrxfLgqd9arIU0s=";
   };
 
   subPackages = [ "cmd" ];
 
-  vendorHash = "sha256-EEOVd15f1SK8InSIG+TuVwWibkf+ePJ5AGZpiMD+RaQ=";
+  vendorHash = "sha256-dGuB68y/JsmfBZLGPgGbGgdRPzVWzveOLjFXOKMp7GY=";
 
   ldflags = [ "-s" "-w" "-X main.version=v${version}" ];
 
