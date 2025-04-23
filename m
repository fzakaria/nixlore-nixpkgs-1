From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nh: add NotAShelf to maintainers
Date: Wed, 23 Apr 2025 19:16:35 +0000
Message-ID: <401205.patch.2a9a8f20eb20@nixpkgs.nixlore.dev>
In-Reply-To: <401205@nixpkgs.nixlore.dev>
References: <401205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401205/commits/2a9a8f20eb20de32c646fd7e4bb7153c7d025793
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index de14c9ca3470..ba7aa95779a6 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -70,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "nh";
     maintainers = with lib.maintainers; [
       drupol
+      NotAShelf
       viperML
     ];
   };
