From: "Alexander Nortung" <alexander.nortung@oakdigital.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-cli: change license to unfreeRedistributable
Date: Wed, 19 Mar 2025 06:13:20 +0000
Message-ID: <391194.patch.b8a059e54acd@nixpkgs.nixlore.dev>
In-Reply-To: <391194@nixpkgs.nixlore.dev>
References: <391194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391194/commits/b8a059e54acd4e3d4c10d18f643362648d5c6aec
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confluent-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/confluent-cli/package.nix b/pkgs/by-name/co/confluent-cli/package.nix
index f6ea7d725ef8..87d5c364691d 100644
--- a/pkgs/by-name/co/confluent-cli/package.nix
+++ b/pkgs/by-name/co/confluent-cli/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     description = "Confluent CLI";
     homepage = "https://docs.confluent.io/confluent-cli/current/overview.html";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [
       rguevara84
       autophagy
