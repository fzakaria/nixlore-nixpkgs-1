From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vapoursynth: 70 -> 70.11
Date: Mon, 31 Mar 2025 17:17:43 +0000
Message-ID: <394961.patch.3651a46d7a52@nixpkgs.nixlore.dev>
In-Reply-To: <394961@nixpkgs.nixlore.dev>
References: <394961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394961/commits/3651a46d7a525a05fb210f1e3feec4357f950859
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
index f2b57cddf493..88912e2f0926 100644
--- a/pkgs/by-name/va/vapoursynth/package.nix
+++ b/pkgs/by-name/va/vapoursynth/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vapoursynth";
-  version = "70";
+  version = "70.11";
 
   src = fetchFromGitHub {
     owner = "vapoursynth";
     repo = "vapoursynth";
     rev = "R${version}";
-    hash = "sha256-jkRjFKHNTekXluSKQ33QqsGRy7LKnkmG97U5WIjI6EM=";
+    hash = "sha256-zeVfHvllaGrbm7/rgnikcrMaY7AoQ6mXuXLofTfQBuU=";
   };
 
   nativeBuildInputs = [
