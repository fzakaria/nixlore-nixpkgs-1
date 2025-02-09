From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] mpris-timer: 2.0.5 -> 2.1.1
Date: Sun, 09 Feb 2025 22:25:57 +0000
Message-ID: <380742.patch.34c2c46d14dc@nixpkgs.nixlore.dev>
In-Reply-To: <380742@nixpkgs.nixlore.dev>
References: <380742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380742/commits/34c2c46d14dceceb43971b0e9410a6789db91e89
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d33d12d217c07cbeba90b96d009ab3e351698c4)
---
 pkgs/by-name/mp/mpris-timer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpris-timer/package.nix b/pkgs/by-name/mp/mpris-timer/package.nix
index e957925af3a8..245452ea1b72 100644
--- a/pkgs/by-name/mp/mpris-timer/package.nix
+++ b/pkgs/by-name/mp/mpris-timer/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "mpris-timer";
-  version = "2.0.5";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "efogdev";
     repo = "mpris-timer";
     tag = version;
-    hash = "sha256-LNaf+nTQHpHOvUXdNzKexXGa0petWp+26UeLqfmjpZw=";
+    hash = "sha256-uFQJSKQ9k0fiOhzydJ7frs2kns9pSdZGILPGCW3QA1w=";
   };
 
   vendorHash = "sha256-vCzQiQsljNyI7nBYvq+C/dv0T186Lsj7rOq5xHMs3c0=";
