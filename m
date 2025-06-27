From: "goose121" <goose121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Import fetchFromCodeberg
Date: Fri, 27 Jun 2025 21:28:29 +0000
Message-ID: <420636.patch.2c110d752014@nixpkgs.nixlore.dev>
In-Reply-To: <420636@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636/commits/2c110d7520141cc660b459eda215a7a0a851d123
X-GitHub-Login: goose121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exfetch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exfetch/package.nix b/pkgs/by-name/ex/exfetch/package.nix
index c1f87e17d774..8333e955be16 100644
--- a/pkgs/by-name/ex/exfetch/package.nix
+++ b/pkgs/by-name/ex/exfetch/package.nix
@@ -1,6 +1,6 @@
 {
   crystal,
-  fetchFromGitea,
+  fetchFromCodeberg,
   lib,
 }:
 
