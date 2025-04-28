From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fluffychat: add tebriel as maintainer
Date: Mon, 28 Apr 2025 17:10:24 +0000
Message-ID: <402577.patch.7fc007f3ef95@nixpkgs.nixlore.dev>
In-Reply-To: <402577@nixpkgs.nixlore.dev>
References: <402577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402577/commits/7fc007f3ef9554bf4e74ce4b1d84c7a22331b3ea
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index 86cb721f1ee6..0686fb8fb4a5 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -49,6 +49,7 @@ flutter327.buildFlutterApplication (
       maintainers = with maintainers; [
         mkg20001
         gilice
+        tebriel
       ];
       platforms = [
         "x86_64-linux"
