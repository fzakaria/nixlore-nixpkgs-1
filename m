From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] containerd: add getchoo to maintainers
Date: Sun, 17 Nov 2024 01:59:23 +0000
Message-ID: <356618.patch.0422fd66356a@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618/commits/0422fd66356ad4adcc9c53cd05deabd6bbd89f49
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index c2033f38cdeb..33d9a5f335c0 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -85,6 +85,7 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [
       offline
       vdemeester
+      getchoo
     ];
     mainProgram = "containerd";
     platforms = lib.platforms.linux;
