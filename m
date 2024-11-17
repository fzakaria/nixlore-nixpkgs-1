From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] containerd: add meta.mainProgram
Date: Sun, 17 Nov 2024 01:59:21 +0000
Message-ID: <356618.patch.eb399ae2b222@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/eb399ae2b22273b93f2aa889f57ea61629f09ec4
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index e2e812d646f7..c2033f38cdeb 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -86,6 +86,7 @@ buildGoModule rec {
       offline
       vdemeester
     ];
+    mainProgram = "containerd";
     platforms = lib.platforms.linux;
   };
 }
