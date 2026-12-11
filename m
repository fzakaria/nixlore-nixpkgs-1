From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] pinit: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:11:47 +0000
Message-ID: <600996.patch.7303f90fb1b6@nixpkgs.nixlore.dev>
In-Reply-To: <600996@nixpkgs.nixlore.dev>
References: <600996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600996/commits/7303f90fb1b65354aa899b5489dde34623b9efca
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pi/pinit/package.nix b/pkgs/by-name/pi/pinit/package.nix
index c0296b5239d7..e9dedd6ce86b 100644
--- a/pkgs/by-name/pi/pinit/package.nix
+++ b/pkgs/by-name/pi/pinit/package.nix
@@ -23,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v/GFgEStQPQxwnPiTCa8gSDj8jZqJkUqLRV/WfBx3Tc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
