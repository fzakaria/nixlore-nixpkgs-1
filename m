From: "Darwin Cereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] Update pkgs/by-name/ma/manager-io/package.nix
Date: Wed, 25 Dec 2024 17:02:43 +0000
Message-ID: <368162.patch.01637a1f5d6b@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162/commits/01637a1f5d6b8206afa25478584f6b6a76dc2d98
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/by-name/ma/manager-io/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ma/manager-io/package.nix b/pkgs/by-name/ma/manager-io/package.nix
index e9f4818daddb..3dae9743a3ec 100644
--- a/pkgs/by-name/ma/manager-io/package.nix
+++ b/pkgs/by-name/ma/manager-io/package.nix
@@ -10,6 +10,11 @@ appimageTools.wrapType2 rec {
     url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
     hash = "sha256-Q4bH1cFvZfNSOWGXmg/RAOtjK6u5p2iRfUrOvetnoOs=";
   };
+
+  extraPkgs =
+    pkgs: with pkgs; [
+      icu
+    ];
   meta = {
     description = "Accounting software for Windows, Mac and Linux";
     homepage = "https://www.manager.io";
