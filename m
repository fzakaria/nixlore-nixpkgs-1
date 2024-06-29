From: "Martin Wimpress" <304639+flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/applications/virtualization/quickgui/default.nix
Date: Sat, 29 Jun 2024 14:02:13 +0000
Message-ID: <323381.patch.0b00d4e7a690@nixpkgs.nixlore.dev>
In-Reply-To: <323381@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381/commits/0b00d4e7a6902d342d6643559f652934fd69b189
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/virtualization/quickgui/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
index a607bd146428..dfbb801c0499 100644
--- a/pkgs/applications/virtualization/quickgui/default.nix
+++ b/pkgs/applications/virtualization/quickgui/default.nix
@@ -18,6 +18,7 @@ flutter.buildFlutterApplication rec {
     rev = version;
     hash = "sha256-M2Qy66RqsjXg7ZpHwaXCN8qXRIsisnIyaENx3KqmUfQ=";
   };
+
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
   gitHashes = {
