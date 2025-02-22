From: "Rachel Podya" <homicide@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: 5.10.3.1 -> 5.11.1.1
Date: Sat, 22 Feb 2025 23:05:59 +0000
Message-ID: <384361.patch.fe1e141cb01d@nixpkgs.nixlore.dev>
In-Reply-To: <384361@nixpkgs.nixlore.dev>
References: <384361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384361/commits/fe1e141cb01d6736af2bced5ebe4237491440d8a
X-GitHub-Login: stellessia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index e7aa414e3e3c..75be65d5fcab 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "5.10.3.1";
+      version = "5.11.1.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
         rev = "refs/tags/v${finalAttrs.version}";
-        hash = "sha256-vnsQHvBQLc5ZCeGDW3msAPNHgWB7llgEIraNpdb/Fks=";
+        hash = "sha256-vloirkfA+BXTOSMgg7epcn5CM798HI3ATQHCf/i99TE=";
         fetchSubmodules = true;
       };
 
