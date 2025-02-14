From: "kiara" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ni/nickel/package.nix
Date: Fri, 14 Feb 2025 16:58:27 +0000
Message-ID: <382096.patch.b016a90a5d52@nixpkgs.nixlore.dev>
In-Reply-To: <382096@nixpkgs.nixlore.dev>
References: <382096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382096/commits/b016a90a5d52217bfd8a982b8be21b5eadc16e42
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/ni/nickel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 8c7e4d3747fa..a59749ea4386 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -53,6 +53,7 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     # https://github.com/tweag/nickel/blob/1.10.0/git/tests/main.rs#L60
+    # fails because src is not a git repo
     # `cmd.current_dir(repo.path()).output()` errors with `NotFound`
     "--skip=fetch_targets"
   ];
