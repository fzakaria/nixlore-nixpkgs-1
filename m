From: "Colin Sane" <accounts.github@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hare-ev: remove unnecessary `rec`
Date: Fri, 15 Dec 2023 17:52:56 +0000
Message-ID: <274505.patch.9f1bfb2ad78b@nixpkgs.nixlore.dev>
In-Reply-To: <274505@nixpkgs.nixlore.dev>
References: <274505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274505/commits/9f1bfb2ad78bfd6512e16bd9d56ffb04e40c90b7
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/development/hare-third-party/hare-ev/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/hare-third-party/hare-ev/default.nix b/pkgs/development/hare-third-party/hare-ev/default.nix
index 491bfcfa18c1..2186c0eaf532 100644
--- a/pkgs/development/hare-third-party/hare-ev/default.nix
+++ b/pkgs/development/hare-third-party/hare-ev/default.nix
@@ -5,7 +5,7 @@
 , unstableGitUpdater
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "hare-ev";
   version = "unstable-2023-10-31";
 
