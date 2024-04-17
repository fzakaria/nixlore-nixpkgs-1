From: "Blusk" <bluskript@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-inspect: Fix package description
Date: Wed, 17 Apr 2024 03:50:50 +0000
Message-ID: <304709.patch.c653c1bbc097@nixpkgs.nixlore.dev>
In-Reply-To: <304709@nixpkgs.nixlore.dev>
References: <304709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304709/commits/c653c1bbc0977a9cd541edef42887d6ceda3b8d8
X-GitHub-Login: bluskript
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-inspect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
index a98c88461ec8..a77365dcc18f 100644
--- a/pkgs/by-name/ni/nix-inspect/package.nix
+++ b/pkgs/by-name/ni/nix-inspect/package.nix
@@ -50,7 +50,7 @@ in
     '';
 
     meta = with lib; {
-      description = "A Rust package for inspecting Nix expressions";
+      description = "Interactive TUI for inspecting nix configs and other expressions";
       homepage = "https://github.com/bluskript/nix-inspect";
       license = licenses.mit;
       maintainers = with maintainers; [blusk];
