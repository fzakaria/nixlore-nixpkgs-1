From: "Rachel Podya" <homicide@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] materialgram: 5.12.5.1 -> 5.13.1.1
Date: Mon, 14 Apr 2025 11:50:50 +0000
Message-ID: <398549.patch.f1a2b6d7f11d@nixpkgs.nixlore.dev>
In-Reply-To: <398549@nixpkgs.nixlore.dev>
References: <398549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398549/commits/f1a2b6d7f11d88306ca9686e89126214355f75f7
X-GitHub-Login: stellessia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/materialgram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/materialgram/package.nix b/pkgs/by-name/ma/materialgram/package.nix
index 11263148c813..3466cf0a9dc4 100644
--- a/pkgs/by-name/ma/materialgram/package.nix
+++ b/pkgs/by-name/ma/materialgram/package.nix
@@ -11,13 +11,13 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "materialgram-unwrapped";
-      version = "5.12.5.1";
+      version = "5.13.1.1";
 
       src = fetchFromGitHub {
         owner = "kukuruzka165";
         repo = "materialgram";
         rev = "refs/tags/v${finalAttrs.version}";
-        hash = "sha256-l6pVqmz8rfNhta2nCJISLl/nZqoSDBD3QrskmmhoQM4=";
+        hash = "sha256-w8PfUPtAXRTNcltwdiNQDGk3KapbTXiCFRU0kaBxZcE=";
         fetchSubmodules = true;
       };
 
