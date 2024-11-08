From: "Mark Hakansson" <mark.hakansson@kiteshield.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] mdbook-plantuml: 0.8.0 -> 2.0.0
Date: Fri, 08 Nov 2024 22:40:49 +0000
Message-ID: <354622.patch.4ca7c7e30e48@nixpkgs.nixlore.dev>
In-Reply-To: <354622@nixpkgs.nixlore.dev>
References: <354622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354622/commits/4ca7c7e30e48c57c7189aaca5f380d714c30b9fb
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-plantuml/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-plantuml/package.nix b/pkgs/by-name/md/mdbook-plantuml/package.nix
index b7b7ce338a91..6ee9fdbb62b3 100644
--- a/pkgs/by-name/md/mdbook-plantuml/package.nix
+++ b/pkgs/by-name/md/mdbook-plantuml/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "mdbook-plantuml";
-  version = "0.8.0-unstable-2022-12-28";
+  version = "v2.0.0";
 
   src = fetchFromGitHub {
     owner = "sytsereitsma";
     repo = "mdbook-plantuml";
-    rev = "c156b53aad6d7bce8479e5406a4a3465c12714ef";
-    hash = "sha256-5/6NQO++MsV7GS69jGkdpkiRhadtQyYZeHreft4h6hQ=";
+    rev = "dae70cfd3deb8438127cc369a92ecefe24acb6a2";
+    hash = "sha256-PNVWeXbYDX/PYFCSPKKeqdbhLl9hmDOK7i7lWQlbEK0=";
   };
 
-  cargoHash = "sha256-LzzAaWLDODbqGNVeEULLOgrpyLGKzaknIbLjKyF2zBw=";
+  cargoHash = "sha256-8DKnINclcX0WwRtCTv7DUBx/6omRvda3qg3a1g1lyFA=";
 
   nativeBuildInputs = [ pkg-config ];
 
