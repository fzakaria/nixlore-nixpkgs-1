From: "killian" <26600206+xtrm-en@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang18Stdenv: init
Date: Sat, 01 Jun 2024 07:33:00 +0000
Message-ID: <316349.patch.f88c037c7398@nixpkgs.nixlore.dev>
In-Reply-To: <316349@nixpkgs.nixlore.dev>
References: <316349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316349/commits/f88c037c739803d28c8a1c40927f4ad5dc31117e
X-GitHub-Login: qtdyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9cccfbaa7caf..cf46e3e12c6b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -218,6 +218,7 @@ mapAliases ({
   clang15Stdenv = lowPrio llvmPackages_15.stdenv;
   clang16Stdenv = lowPrio llvmPackages_16.stdenv;
   clang17Stdenv = lowPrio llvmPackages_17.stdenv;
+  clang18Stdenv = lowPrio llvmPackages_18.stdenv;
 
   clang-tools_6 = throw "clang-tools_6 has been removed from nixpkgs"; # Added 2024-01-08
   clang-tools_7 = throw "clang-tools_7 has been removed from nixpkgs"; # Added 2023-11-19
