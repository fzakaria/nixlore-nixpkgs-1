From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] focuswriter: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:22:45 +0000
Message-ID: <601260.patch.7a9b677c7240@nixpkgs.nixlore.dev>
In-Reply-To: <601260@nixpkgs.nixlore.dev>
References: <601260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601260/commits/7a9b677c72401128ea5f605ee352889fd9ebc836
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/focuswriter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fo/focuswriter/package.nix b/pkgs/by-name/fo/focuswriter/package.nix
index c9cae8fc2af3..cc7b7e3966bd 100644
--- a/pkgs/by-name/fo/focuswriter/package.nix
+++ b/pkgs/by-name/fo/focuswriter/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Rr2v9WpyeE57uikPGvbS58Zzhb1NAIAUMblF8LWIcVo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     cmake
