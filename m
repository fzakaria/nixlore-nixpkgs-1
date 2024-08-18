From: "Jono Chang" <j.g.chang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipe: 0.23.3 -> 0.23.4
Date: Sun, 18 Aug 2024 11:35:38 +0000
Message-ID: <335584.patch.038e90dd757f@nixpkgs.nixlore.dev>
In-Reply-To: <335584@nixpkgs.nixlore.dev>
References: <335584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335584/commits/038e90dd757f4f72d65dde8eb5c620ad5ce19162
X-GitHub-Login: jonochang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steampipe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
index 0e009f769208..0cf04bde52d4 100644
--- a/pkgs/by-name/st/steampipe/package.nix
+++ b/pkgs/by-name/st/steampipe/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule rec {
   pname = "steampipe";
-  version = "0.23.3";
+  version = "0.23.4";
 
   src = fetchFromGitHub {
     owner = "turbot";
     repo = "steampipe";
     rev = "refs/tags/v${version}";
-    hash = "sha256-V8wy9Q3FU4Ts7cer3tkv3gQbHebje3XRgm+IOg3Xs+c=";
+    hash = "sha256-hJETC1mDcovRtRxb7Xwr3HFUo56TNMLvSZZt1cjGjDg=";
   };
 
-  vendorHash = "sha256-OVWgDVF2d+OYYCSn+UlSMTfIS+5nFeI2qY41DyX7y/A=";
+  vendorHash = "sha256-8dPjXKGcqiDWUlQwbUafpIe18x8P3BXVOcvU5s4nFQo=";
   proxyVendor = true;
 
   postPatch = ''
