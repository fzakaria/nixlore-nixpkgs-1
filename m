From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] wireplumber: 0.5.7 -> 0.5.8
Date: Thu, 13 Feb 2025 19:03:27 +0000
Message-ID: <381838.patch.87306ec29590@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/87306ec2959047046cdf2cb2d83b02102a8f104e
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/wireplumber/-/compare/0.5.7...0.5.8
(cherry picked from commit 8af087b47c875cae57139adfd6a96fff7b42ce78)
---
 pkgs/development/libraries/pipewire/wireplumber.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index 958f0d52ab0e..d3f60a42cf7e 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "wireplumber";
-  version = "0.5.7";
+  version = "0.5.8";
 
   outputs = [
     "out"
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     owner = "pipewire";
     repo = "wireplumber";
     rev = version;
-    hash = "sha256-KZ4ECpDZhTBQKylJwP3OcsyjZ1ktqwWUZFg9j9KvNsM=";
+    hash = "sha256-RILzGhFQEpwGlpLbTzw7qrXIX3uNQZfJJ4d5ftXZzzw=";
   };
 
   nativeBuildInputs =
