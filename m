From: "Lena Fuhrimann" <6780471+cloudlena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove 1000101 from blockbook maintainers
Date: Thu, 29 May 2025 07:46:46 +0000
Message-ID: <411997.patch.9ab1005f0a1f@nixpkgs.nixlore.dev>
In-Reply-To: <411997@nixpkgs.nixlore.dev>
References: <411997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411997/commits/9ab1005f0a1fcab4d80dc0047c5020d54ad38d08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per their wish in https://github.com/NixOS/nixpkgs/pull/410469#issuecomment-2908132051

(cherry picked from commit 6a07e51fe19c8927e91e701b2f146ffa32ccf3d7)
---
 pkgs/by-name/bl/blockbook/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bl/blockbook/package.nix b/pkgs/by-name/bl/blockbook/package.nix
index a2d908df991e..43f5bacc0f42 100644
--- a/pkgs/by-name/bl/blockbook/package.nix
+++ b/pkgs/by-name/bl/blockbook/package.nix
@@ -82,7 +82,6 @@ buildGoModule rec {
     license = licenses.agpl3Only;
     maintainers = with maintainers; [
       mmahut
-      _1000101
     ];
     platforms = platforms.unix;
     mainProgram = "blockbook";
