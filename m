From: "Alexis (Poliorcetics) Bourget" <ab_github@poliorcetiq.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just: 1.14.0 -> 1.15.0
Date: Mon, 16 Oct 2023 09:09:53 +0000
Message-ID: <261360.patch.da026afb637e@nixpkgs.nixlore.dev>
In-Reply-To: <261360@nixpkgs.nixlore.dev>
References: <261360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261360/commits/da026afb637e6ee39eabeed0efbfa6a6c8d97eff
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/just/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
index f95483c144a2..041491aec738 100644
--- a/pkgs/development/tools/just/default.nix
+++ b/pkgs/development/tools/just/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , rustPlatform
 , coreutils
-, bash
 , installShellFiles
 , libiconv
 , mdbook
