From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluffychat: add aleksana to maintainers
Date: Sun, 18 May 2025 12:14:08 +0000
Message-ID: <408364.patch.97e834870b1b@nixpkgs.nixlore.dev>
In-Reply-To: <408364@nixpkgs.nixlore.dev>
References: <408364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408364/commits/97e834870b1b242a5c68dfce54caa66fde9ded8d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
