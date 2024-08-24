From: "Kaleo" <kaleocheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: 185.4.6054 -> 206.3.6386
Date: Sat, 24 Aug 2024 03:41:17 +0000
Message-ID: <336931.patch.d15cef1e2f85@nixpkgs.nixlore.dev>
In-Reply-To: <336931@nixpkgs.nixlore.dev>
References: <336931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336931/commits/d15cef1e2f8578936493798e2af5cda42972ede0
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index e785bdccd2bc..3026fd84e9f4 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -7,7 +7,7 @@ assert lib.elem stdenv.hostPlatform.system platforms;
 # Dropbox client to bootstrap installation.
 # The client is self-updating, so the actual version may be newer.
 let
-  version = "185.4.6054";
+  version = "206.3.6386";
 
   arch = {
     x86_64-linux = "x86_64";
