From: "Edwin Hermans" <edwin@madtech.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devbox: add madeddie as maintainer
Date: Mon, 28 Apr 2025 20:14:30 +0000
Message-ID: <402615.patch.fd8f3ba6cb7b@nixpkgs.nixlore.dev>
In-Reply-To: <402615@nixpkgs.nixlore.dev>
References: <402615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402615/commits/fd8f3ba6cb7bbb194f1ccce3865a556bc99a2839
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
index 9a0a690af2fd..80e901cf0670 100644
--- a/pkgs/development/tools/devbox/default.nix
+++ b/pkgs/development/tools/devbox/default.nix
@@ -45,6 +45,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       urandom
       lagoja
+      madeddie
     ];
   };
 }
