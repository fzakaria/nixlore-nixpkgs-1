From: "Sidharth Kshatriya" <sid.kshatriya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clang17Stdenv: add definition
Date: Thu, 21 Dec 2023 04:20:24 +0000
Message-ID: <275768.patch.c757971da1e7@nixpkgs.nixlore.dev>
In-Reply-To: <275768@nixpkgs.nixlore.dev>
References: <275768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275768/commits/c757971da1e72fba651fd0e77488bbe172b05420
X-GitHub-Login: sidkshatriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8fa94e82377a..32b5dd372526 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -177,6 +177,7 @@ mapAliases ({
   clang14Stdenv = lowPrio llvmPackages_14.stdenv;
   clang15Stdenv = lowPrio llvmPackages_15.stdenv;
   clang16Stdenv = lowPrio llvmPackages_16.stdenv;
+  clang17Stdenv = lowPrio llvmPackages_17.stdenv;
 
   clang-tools_7  = throw "clang-tools_7 has been removed from nixpkgs"; # Added 2023-11-19
   clang_7  = throw "clang_7 has been removed from nixpkgs"; # Added 2023-11-19
