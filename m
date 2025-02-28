From: "Brandon Bennett" <brandon@brbe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ent-go: 0.14.0 -> 0.14.3
Date: Fri, 28 Feb 2025 16:26:32 +0000
Message-ID: <385834.patch.920eb26ca39e@nixpkgs.nixlore.dev>
In-Reply-To: <385834@nixpkgs.nixlore.dev>
References: <385834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385834/commits/920eb26ca39e283ff3e451bce9678b532d4c9104
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ent-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/ent-go/package.nix b/pkgs/by-name/en/ent-go/package.nix
index acd896da42fe..91991af8ec2e 100644
--- a/pkgs/by-name/en/ent-go/package.nix
+++ b/pkgs/by-name/en/ent-go/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "ent-go";
-  version = "0.14.0";
+  version = "0.14.3";
 
   src = fetchFromGitHub {
     owner = "ent";
     repo = "ent";
     rev = "v${version}";
-    sha256 = "sha256-Jq5txpjv2JxypOXYA8JKT0CNMIaJksMUIdnbwflVMZA=";
+    sha256 = "sha256-rKGzYOdNaSbFyHIuytuppYjpiTz1/tcvXel1SjtwEhA=";
   };
 
-  vendorHash = "sha256-9KdSGIyi95EVQq9jGoVqK8aq3JXlQXB+Qwlh/Kfz4Oc=";
+  vendorHash = "sha256-ec5tA9TsDKGnHVZWilLj7bdHrd46uQcNQ8YCK/s6UAY=";
 
   subPackages = [ "cmd/ent" ];
 
