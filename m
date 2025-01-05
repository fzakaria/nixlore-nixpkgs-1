From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chatterino2: add marie as a maintainer
Date: Sun, 05 Jan 2025 16:42:02 +0000
Message-ID: <371181.patch.861bc667a86c@nixpkgs.nixlore.dev>
In-Reply-To: <371181@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181/commits/861bc667a86c13dee1b2677b741423fc510b5bf5
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
index ff7ec75cf81b..127dbeecae8f 100644
--- a/pkgs/by-name/ch/chatterino2/package.nix
+++ b/pkgs/by-name/ch/chatterino2/package.nix
@@ -38,6 +38,7 @@
     maintainers = with lib.maintainers; [
       rexim
       supa
+      marie
     ];
   };
 })
