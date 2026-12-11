From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] gapless: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:43 +0000
Message-ID: <600996.patch.8b120644af02@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/8b120644af02e9a5590c904c0c398745964229ed
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gapless/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ga/gapless/package.nix b/pkgs/by-name/ga/gapless/package.nix
index b2f627e4978d..0d5ab3feeba9 100644
--- a/pkgs/by-name/ga/gapless/package.nix
+++ b/pkgs/by-name/ga/gapless/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ciEjJp0SS89+UUqEAV+Aqe4OZS5kFoySRhO8f6UmCQI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
