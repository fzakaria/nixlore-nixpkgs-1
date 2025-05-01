From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: maintainers: drop gilice
Date: Thu, 01 May 2025 15:22:43 +0000
Message-ID: <403341.patch.f1c80663d385@nixpkgs.nixlore.dev>
In-Reply-To: <403341@nixpkgs.nixlore.dev>
References: <403341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403341/commits/f1c80663d38564f37fa1450a1141d3aa6c7f4cca
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 0686fb8fb4a5..7973f138768a 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -48,7 +48,6 @@ flutter327.buildFlutterApplication (
       mainProgram = "fluffychat";
       maintainers = with maintainers; [
         mkg20001
-        gilice
         tebriel
       ];
       platforms = [
