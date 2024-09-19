From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_xanmod: 6.6.51 -> 6.6.52
Date: Thu, 19 Sep 2024 20:26:11 +0000
Message-ID: <343115.patch.a4eb2ac49f1f@nixpkgs.nixlore.dev>
In-Reply-To: <343115@nixpkgs.nixlore.dev>
References: <343115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343115/commits/a4eb2ac49f1fda386fc69d6c775d4bfd06e669dc
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index a9e75b651156..fa2c4fbf3c73 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -7,8 +7,8 @@ let
   # kernel config in the xanmod version commit
   variants = {
     lts = {
-      version = "6.6.51";
-      hash = "sha256-dNUTePfL6cAA0EmEG/D36dNJUobDRBHR5+BYrLIYot4=";
+      version = "6.6.52";
+      hash = "sha256-bTsxESXY0uhx9/UjUg9cATC1ErfkxF1gH8TXimYVzX4=";
     };
     main = {
       version = "6.10.10";
