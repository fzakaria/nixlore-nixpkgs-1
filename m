From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] fluffychat: add aleksana to maintainers
Date: Wed, 21 May 2025 16:48:17 +0000
Message-ID: <409481.patch.341df29b3aed@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/341df29b3aed2ee8eb6d65a36331da287402c90a
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 97e834870b1b242a5c68dfce54caa66fde9ded8d)
---
 pkgs/by-name/fl/fluffychat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 23eeca8e343e..3a5f6e756fb6 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -49,6 +49,7 @@ flutter327.buildFlutterApplication (
       maintainers = with maintainers; [
         mkg20001
         tebriel
+        aleksana
       ];
       platforms = [
         "x86_64-linux"
