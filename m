From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-color-output: 2.5.1 -> 2.6.1
Date: Sun, 23 Mar 2025 20:53:39 +0000
Message-ID: <392509.patch.36321431d165@nixpkgs.nixlore.dev>
In-Reply-To: <392509@nixpkgs.nixlore.dev>
References: <392509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392509/commits/36321431d165ed8bbfb04cccb598ef377b6c406c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-color-output/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
index 5b6f643eb9dc..9008d9ac70f1 100644
--- a/pkgs/by-name/do/docker-color-output/package.nix
+++ b/pkgs/by-name/do/docker-color-output/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "docker-color-output";
-  version = "2.5.1";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "devemio";
     repo = "docker-color-output";
     tag = version;
-    hash = "sha256-rnCZ+6t6iOiLBynp1EPshO+/otAdtu8yy1FqFkYB07w=";
+    hash = "sha256-r11HNRXnmTC1CJR871sX7xW9ts9KAu1+azwIwXH09qg=";
   };
 
   vendorHash = null;
