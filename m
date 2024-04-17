From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] firefoxpwa: add adamcstephens as maintainer
Date: Wed, 17 Apr 2024 13:16:16 +0000
Message-ID: <304785.patch.e7722c104775@nixpkgs.nixlore.dev>
In-Reply-To: <304785@nixpkgs.nixlore.dev>
References: <304785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304785/commits/e7722c10477579c3d5f6857a81752a1e40d30f47
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefoxpwa/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
index 1329b4171014..d5aa674016d1 100644
--- a/pkgs/by-name/fi/firefoxpwa/package.nix
+++ b/pkgs/by-name/fi/firefoxpwa/package.nix
@@ -150,6 +150,7 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mpl20;
     platforms = platforms.unix;
     maintainers = with maintainers; [
+      adamcstephens
       camillemndn
       pasqui23
     ];
