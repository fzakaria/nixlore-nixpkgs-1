From: "Andy Zhang" <1329212+zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beeper: add zh4ngx as maintainer
Date: Thu, 03 Apr 2025 00:15:03 +0000
Message-ID: <395624.patch.18130a4a5ba8@nixpkgs.nixlore.dev>
In-Reply-To: <395624@nixpkgs.nixlore.dev>
References: <395624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395624/commits/18130a4a5ba899b81412ed35acb83a9b19186d5c
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 9ef8395a17bf..ac81afa387b1 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -69,6 +69,7 @@ appimageTools.wrapType2 {
       jshcmpbll
       mjm
       edmundmiller
+      zh4ngx
     ];
     platforms = [ "x86_64-linux" ];
   };
