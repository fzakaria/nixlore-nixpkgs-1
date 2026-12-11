From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gweled: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:44 +0000
Message-ID: <600996.patch.3a40c6d86b97@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/3a40c6d86b977d02a1f18b0ea3345d461949ee6a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gweled/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gw/gweled/package.nix b/pkgs/by-name/gw/gweled/package.nix
index 45d16fd45848..425fc2a009e9 100644
--- a/pkgs/by-name/gw/gweled/package.nix
+++ b/pkgs/by-name/gw/gweled/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-cm1z6l2tfYBFVFcvsnQ6cI3pQDnJMzn6SUC20gnBF5w=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
