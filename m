From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/41] eksctl: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:32 +0000
Message-ID: <419017.patch.804b2e64ebe4@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/804b2e64ebe4492173624dbd3a752ade1d26b7c1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2db333d9e0cebe7fd7c811fa0d6941f61b6b3725)
---
 pkgs/by-name/ek/eksctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ek/eksctl/package.nix b/pkgs/by-name/ek/eksctl/package.nix
index 79d4e5585fd9..9748cf5f5952 100644
--- a/pkgs/by-name/ek/eksctl/package.nix
+++ b/pkgs/by-name/ek/eksctl/package.nix
@@ -51,6 +51,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       xrelkd
       Chili-Man
+      ryan4yin
     ];
     mainProgram = "eksctl";
   };
