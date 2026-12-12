From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] footage: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:28:49 +0000
Message-ID: <601265.patch.42b8c58c34bb@nixpkgs.nixlore.dev>
In-Reply-To: <601265@nixpkgs.nixlore.dev>
References: <601265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601265/commits/42b8c58c34bb246b38f4e9725f38fcdfe3e19c64
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/footage/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fo/footage/package.nix b/pkgs/by-name/fo/footage/package.nix
index 1790d42f1054..bd1009862ccd 100644
--- a/pkgs/by-name/fo/footage/package.nix
+++ b/pkgs/by-name/fo/footage/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-H8sv7faI/qbmcP7ir++/vIpN+cvRQ254rXmAvGyjdsY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cargo
     rustc
