From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-excalidraw: 21 -> 22
Date: Tue, 18 Feb 2025 09:45:40 +0000
Message-ID: <383065.patch.92b4ef5b707e@nixpkgs.nixlore.dev>
In-Reply-To: <383065@nixpkgs.nixlore.dev>
References: <383065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383065/commits/92b4ef5b707eb1b08d9108180f0dd78f85c46b45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-excalidraw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jitsi-excalidraw/package.nix b/pkgs/by-name/ji/jitsi-excalidraw/package.nix
index 26b91355a739..5bc21219364b 100644
--- a/pkgs/by-name/ji/jitsi-excalidraw/package.nix
+++ b/pkgs/by-name/ji/jitsi-excalidraw/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage rec {
   pname = "jitsi-excalidraw-backend";
-  version = "21";
+  version = "22";
 
   src = fetchFromGitHub {
     owner = "jitsi";
