From: "allusive-dev" <jasper@allusive.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-allusive: 0.3.2 -> 1.2.3
Date: Tue, 31 Oct 2023 10:42:28 +0000
Message-ID: <264565.patch.4bc3f5bb12eb@nixpkgs.nixlore.dev>
In-Reply-To: <264565@nixpkgs.nixlore.dev>
References: <264565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264565/commits/4bc3f5bb12eb239329fbac74c82d8ddd9ecae784
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/picom/picom-allusive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/picom/picom-allusive.nix b/pkgs/applications/window-managers/picom/picom-allusive.nix
index eb31dd9ccdff..ee248f26b07d 100644
--- a/pkgs/applications/window-managers/picom/picom-allusive.nix
+++ b/pkgs/applications/window-managers/picom/picom-allusive.nix
@@ -2,13 +2,13 @@
 
 picom.overrideAttrs (oldAttrs: rec {
   pname = "picom-allusive";
-  version = "0.3.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "allusive-dev";
     repo = "picom-allusive";
     rev = version;
-    hash = "sha256-1zWntz2QKp/O9ZuOUZy9NkCNXFsBqRRvcd0SAr+7G/o=";
+    hash = "sha256-SeL6wJNYF/v6ddDGTZ1xlUNRZA//YVrQQ21HVkSaJDI=";
   };
 
   nativeBuildInputs = [ installShellFiles ] ++ oldAttrs.nativeBuildInputs;
@@ -19,7 +19,7 @@ picom.overrideAttrs (oldAttrs: rec {
   '' + (lib.optionalString (oldAttrs ? postInstall) oldAttrs.postInstall);
 
   meta = (builtins.removeAttrs oldAttrs.meta [ "longDescription" ]) // {
-    description = "A fork of picom featuring improved animations and other features";
+    description = "The only Picom fork you will ever need. With Animations and More";
     homepage = "https://github.com/allusive-dev/picom-allusive";
     license = with lib.licenses; [ mit mpl20 ];
     maintainers = with lib.maintainers; [ allusive ];
