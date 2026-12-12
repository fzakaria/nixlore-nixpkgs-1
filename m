From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: 1.0.118 -> 1.0.125
Date: Sat, 12 Dec 2026 17:25:52 +0000
Message-ID: <601432.patch.9c50e1a1f9b8@nixpkgs.nixlore.dev>
In-Reply-To: <601432@nixpkgs.nixlore.dev>
References: <601432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601432/commits/9c50e1a1f9b8432fb9d8afd2fa5cb3552b5d8b95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 28d41e4a712a..22e1eea60fa1 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -23,15 +23,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "1.0.118";
+  version = "1.0.125";
 
   src = fetchurl {
     url = "https://github.com/github/copilot-cli/releases/download/v${finalAttrs.version}/github-copilot-${finalAttrs.version}-${platform}.tgz";
     hash =
       {
-        "aarch64-darwin" = "sha256-v0VU2zATypRWxM7crTGxNqrrjAru/fSCwIa9N+me7mw=";
-        "x86_64-linux" = "sha256-TqLH8pkRS28bRJ2wwmSX8CjJFBgNYAz4SrtQZf1uJZo=";
-        "aarch64-linux" = "sha256-giX1LTz1R45EAT+X9nkVUFEFNgM6/NB65B+YNlbuFeM=";
+        "aarch64-darwin" = "sha256-nnR9Fv5y3LWHG+4dAgMxZgb7HIRbSmNjr3tTEzK9qjM=";
+        "x86_64-linux" = "sha256-yKCTNkHkVrhSHAAchZ0O/F+Pk5ZVhdIMK10syWQHYQ4=";
+        "aarch64-linux" = "sha256-pUOm7FdbAPOM3zxaDlh8oRZ6OYL3y0BeUv/zajiagfU=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
