From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tectonic-unwrapped.src: update hash
Date: Sun, 26 Jan 2025 20:58:45 +0000
Message-ID: <377119.patch.5ebaf1201f3b@nixpkgs.nixlore.dev>
In-Reply-To: <377119@nixpkgs.nixlore.dev>
References: <377119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377119/commits/5ebaf1201f3bb3e1e67c31eb41072e5a34c6f859
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchSubmodules = true was removed without updating the hash.

Fixes: c98ef4642cb9 ("tectonic: build with nixpkgs harfbuzz")
(cherry picked from commit 89a8c6d4802f847fccd8754a21d9a240bc1d9af9)
---
 pkgs/tools/typesetting/tectonic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
index cd95b8c05854..bf6d4ad84dc8 100644
--- a/pkgs/tools/typesetting/tectonic/default.nix
+++ b/pkgs/tools/typesetting/tectonic/default.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     owner = "tectonic-typesetting";
     repo = "tectonic";
     rev = "tectonic@${version}";
-    sha256 = "sha256-xZHYiaQ8ASUwu0ieHIXcjRaH06SQoB6OR1y7Ok+FjAs=";
+    sha256 = "sha256-dZnUu0g86WJIIvwMgdmwb6oYqItxoYrGQTFNX7I61Bs=";
   };
 
   patches = [
