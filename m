From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] top-level/release-haskell.nix: nixfmt attribute is just an alias now
Date: Fri, 04 Jul 2025 14:09:25 +0000
Message-ID: <422427.patch.49b74e0300d0@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/49b74e0300d05c4f78af87b97ed49559862c89fa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 2d55c838148d..9350d267e323 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -345,7 +345,6 @@ let
         nix-output-monitor
         nix-script
         nix-tree
-        nixfmt
         nixfmt-classic
         nixfmt-rfc-style
         nota
