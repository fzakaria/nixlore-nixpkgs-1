From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] folio: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:42 +0000
Message-ID: <600996.patch.44ddb2a87326@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/44ddb2a87326b06283d27776cf098a64c636f68b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folio/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fo/folio/package.nix b/pkgs/by-name/fo/folio/package.nix
index beaf409ab764..851b57fe16b7 100644
--- a/pkgs/by-name/fo/folio/package.nix
+++ b/pkgs/by-name/fo/folio/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ctBLTGJ0cixqHHOrHmkN1+NyuVr6dcNNtVmquGgMdWE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
