From: "Person1873" <87143469+Person1873@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Update README.md
Date: Sat, 09 Nov 2024 07:44:09 +0000
Message-ID: <354700.patch.50998dc7eb66@nixpkgs.nixlore.dev>
In-Reply-To: <354700@nixpkgs.nixlore.dev>
References: <354700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354700/commits/50998dc7eb665a5c8c678d271bf5883f0cf1df61
X-GitHub-Login: Person1873
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwlmsg/README.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dw/dwlmsg/README.md b/pkgs/by-name/dw/dwlmsg/README.md
index 876dece0d86c..ddd58f7f9690 100644
--- a/pkgs/by-name/dw/dwlmsg/README.md
+++ b/pkgs/by-name/dw/dwlmsg/README.md
@@ -2,7 +2,7 @@ This package depends on DWL being built with the IPC patch found at https://code
 
 this requires the following to be included in your configuration.nix (or flake)
 
-....
+```
 environment.systemPackages = with pkgs; [
   (dwl.overrideAttrs (
     attrs: {
@@ -13,4 +13,4 @@ environment.systemPackages = with pkgs; [
       ];
       }))
     ];
-....
+```
