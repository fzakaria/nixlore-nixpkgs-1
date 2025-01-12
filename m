From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/46] Update coq-packages.nix
Date: Sun, 12 Jan 2025 22:48:00 +0000
Message-ID: <373307.patch.ee3e31b3f656@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/ee3e31b3f656fa6066626637bd352861a7d50d4e
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/coq-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
index 87bf3a7b7a7f..5ca9ddf6db45 100644
--- a/pkgs/top-level/coq-packages.nix
+++ b/pkgs/top-level/coq-packages.nix
@@ -44,6 +44,7 @@ let
       coq-elpi = callPackage ../development/coq-modules/coq-elpi {};
       coq-hammer = callPackage ../development/coq-modules/coq-hammer { };
       coq-hammer-tactics = callPackage ../development/coq-modules/coq-hammer/tactics.nix { };
+      coq-matrix = callPackage ../development/coq-modules/coq-matrix { };
       coq-haskell = callPackage ../development/coq-modules/coq-haskell { };
       coq-lsp = callPackage ../development/coq-modules/coq-lsp {};
       coq-record-update = callPackage ../development/coq-modules/coq-record-update { };
