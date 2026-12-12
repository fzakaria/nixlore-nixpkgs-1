From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] livekit-libwebrtc: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:14:23 +0000
Message-ID: <601304.patch.195f3c10c822@nixpkgs.nixlore.dev>
In-Reply-To: <601304@nixpkgs.nixlore.dev>
References: <601304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601304/commits/195f3c10c822ee84e6258269136a352a3fee853d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-libwebrtc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
index bbe8a140b8cd..d0bbe3fb0872 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/package.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/package.nix
@@ -195,6 +195,9 @@ stdenv.mkDerivation {
     "out"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs =
     (builtins.concatLists (
       lib.mapAttrsToList (
