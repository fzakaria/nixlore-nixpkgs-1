From: =?utf-8?q?Ariel_N=C3=BA=C3=B1ez?= <54999+ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix hash
Date: Sun, 15 Oct 2023 20:39:20 +0000
Message-ID: <261273.patch.76c0eebe4d5e@nixpkgs.nixlore.dev>
In-Reply-To: <261273@nixpkgs.nixlore.dev>
References: <261273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261273/commits/76c0eebe4d5eed088858e94156f1d194d95abd84
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/arcan/arcan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
index a6913f6ebeb4..6823ed158454 100644
--- a/pkgs/desktops/arcan/arcan/default.nix
+++ b/pkgs/desktops/arcan/arcan/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "letoram";
     repo = "arcan";
     rev = "e8a484e7f6cca019174573885876997d56fb7927";
-    hash = "sha256-k/+mbJZc2lSaOejIQBytjpA9kOPIOaCuFGGoY+8PaFs=";
+    hash = "sha256-NahZwQzPSlwuirpiGBv5RnZjXPp+xDlheBLnnwjn7c8=";
   };
 
   nativeBuildInputs = [
