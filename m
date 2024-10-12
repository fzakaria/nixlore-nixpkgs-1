From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] dotnet: add corngood to maintainers
Date: Sat, 12 Oct 2024 11:11:29 +0000
Message-ID: <348077.patch.3a84ed13926b@nixpkgs.nixlore.dev>
In-Reply-To: <348077@nixpkgs.nixlore.dev>
References: <348077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348077/commits/3a84ed13926bcd77cb3df52efee43f3f5b6dada8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/build-dotnet.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
index e9ae30070de7..b43d30eb6c82 100644
--- a/pkgs/development/compilers/dotnet/build-dotnet.nix
+++ b/pkgs/development/compilers/dotnet/build-dotnet.nix
@@ -207,6 +207,7 @@ mkCommon type rec {
     maintainers = with maintainers; [
       kuznero
       mdarocha
+      corngood
     ];
     mainProgram = "dotnet";
     platforms = lib.filter (
