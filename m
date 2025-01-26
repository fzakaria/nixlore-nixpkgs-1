From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-runner: drop `kranzes` from maintainer list
Date: Sun, 26 Jan 2025 21:54:20 +0000
Message-ID: <377137.patch.303859efd64e@nixpkgs.nixlore.dev>
In-Reply-To: <377137@nixpkgs.nixlore.dev>
References: <377137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377137/commits/303859efd64e734df61666085e5e89757b4f652e
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hasn't been active in a long time, see [0] for reference.

[0] https://github.com/NixOS/nixpkgs/pull/360535#pullrequestreview-2474091209

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index b4dc9f0a713f..ee846eadd863 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -58,7 +58,6 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       adamcstephens
-      kranzes
       emilylange
       christoph-heiss
     ];
