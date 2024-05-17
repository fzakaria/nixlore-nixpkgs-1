From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] pantheon.elementary-onboarding: 8.0.2 -> 8.0.3
Date: Fri, 17 May 2024 14:13:57 +0000
Message-ID: <312449.patch.f2f2eb9b775c@nixpkgs.nixlore.dev>
In-Reply-To: <312449@nixpkgs.nixlore.dev>
References: <312449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312449/commits/f2f2eb9b775c8e5efe9c69fbae04a296d1338148
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/onboarding/compare/8.0.2...8.0.3
---
 .../pantheon/desktop/elementary-onboarding/default.nix      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix b/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
index cac0298c6048..d2749bfa5471 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
@@ -16,17 +16,18 @@
   gtk4,
   libadwaita,
   libgee,
+  pantheon-wayland,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-onboarding";
-  version = "8.0.2";
+  version = "8.0.3";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "onboarding";
     rev = version;
-    sha256 = "sha256-tLqLGkcryXGe1wsupgwtnNtFj5aXXUPrwkpxUQmyJFM=";
+    sha256 = "sha256-e8eYBGQ+qTXsp+E3l0g5UI1nYD75z0ibTtzm0WbqlU4=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +47,7 @@ stdenv.mkDerivation rec {
     gtk4
     libadwaita
     libgee
+    pantheon-wayland
   ];
 
   passthru = {
