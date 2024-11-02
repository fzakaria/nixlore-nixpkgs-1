From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-tools: 1.8-unstable-2024-03-18 -> 1.9
Date: Sat, 02 Nov 2024 02:42:43 +0000
Message-ID: <353042.patch.b9e3b9dbb22b@nixpkgs.nixlore.dev>
In-Reply-To: <353042@nixpkgs.nixlore.dev>
References: <353042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353042/commits/b9e3b9dbb22b94bfc880ab5f6bcca69f9255d8ce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ssh-tools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/ssh-tools/default.nix b/pkgs/applications/misc/ssh-tools/default.nix
index 3e0b7e50d93e..8d1f69ca538a 100644
--- a/pkgs/applications/misc/ssh-tools/default.nix
+++ b/pkgs/applications/misc/ssh-tools/default.nix
@@ -2,14 +2,14 @@
 
 buildGoModule rec {
   pname = "ssh-tools";
-  version = "1.8-unstable-2024-03-18";
+  version = "1.9";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "vaporup";
     repo = "ssh-tools";
-    rev = "69c73844b2498c46f1293b129808bfdce8822c28";
-    hash = "sha256-cG75Jn331G0HZZyrE+JWC05f6DgYBz6sx8MTCxsG/vw=";
+    rev = "v${version}";
+    hash = "sha256-ZMjpc2zjvuLJES5ixEHvo7oAx1JGzy60LzN09Ykn/54=";
   };
 
   vendorHash = "sha256-GSFhz3cIRl4XUA18HUeUkrw+AJyOkU3ZrZKYTGsWbug=";
