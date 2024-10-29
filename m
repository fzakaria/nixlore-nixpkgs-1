From: "HackerNCoder" <hackerncoder@encryptionin.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] megasync: don't cp clang-format
Date: Tue, 29 Oct 2024 18:57:53 +0000
Message-ID: <352162.patch.a0f0eafede8a@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162/commits/a0f0eafede8a035794f41dbd509937738e832e11
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
index b0e80a4b5a41..938795d001bb 100644
--- a/pkgs/applications/misc/megasync/default.nix
+++ b/pkgs/applications/misc/megasync/default.nix
@@ -54,8 +54,6 @@ mkDerivation rec {
       git checkout ${rev}
       git submodule update --init src/MEGASync/mega
 
-      cp src/MEGASync/mega/.clang-format .clang-format
-
       rm -rf .git
     ''; # Why so complicated, I just want a single submodule
   };
