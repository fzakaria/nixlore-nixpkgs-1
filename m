From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] arrow-cpp: remove unused input
Date: Thu, 18 Jul 2024 15:13:48 +0000
Message-ID: <328203.patch.e03058e6fe33@nixpkgs.nixlore.dev>
In-Reply-To: <328203@nixpkgs.nixlore.dev>
References: <328203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328203/commits/e03058e6fe33039fb0d6a9fadd314d6359384d01
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 14e6d4968e39..4cec34a0f7f5 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -19,7 +19,6 @@
   boost,
   brotli,
   bzip2,
-  c-ares,
   cmake,
   crc32c,
   curl,
