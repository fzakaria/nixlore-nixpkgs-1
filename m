From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wire-desktop: mac 3.35.4861 -> 3.37.5164
Date: Mon, 14 Oct 2024 10:36:02 +0000
Message-ID: <348502.patch.d0c19f24a10f@nixpkgs.nixlore.dev>
In-Reply-To: <348502@nixpkgs.nixlore.dev>
References: <348502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348502/commits/d0c19f24a10f30c4cd266df8f9151d12df8d0596
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wire-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wire-desktop/package.nix b/pkgs/by-name/wi/wire-desktop/package.nix
index e8fa0bf32109..add62ebec858 100644
--- a/pkgs/by-name/wi/wire-desktop/package.nix
+++ b/pkgs/by-name/wi/wire-desktop/package.nix
@@ -28,7 +28,7 @@ let
 
   version =
     let
-      x86_64-darwin = "3.35.4861";
+      x86_64-darwin = "3.37.5164";
     in
     {
       inherit x86_64-darwin;
@@ -39,7 +39,7 @@ let
 
   hash =
     let
-      x86_64-darwin = "sha256-QPxslMEz1jOH2LceFOdCyVDtpya1SfJ8GWMIAIhie4U=";
+      x86_64-darwin = "sha256-xQ6EaZFE6qdpgFj1Lom37wT8URd5FsRwG89YeM/+U7k=";
     in
     {
       inherit x86_64-darwin;
