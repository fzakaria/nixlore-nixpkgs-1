From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] greetd.greetd: Set mainProgram to `greetd`
Date: Fri, 30 May 2025 11:15:33 +0000
Message-ID: <412309.patch.9efb57e500ad@nixpkgs.nixlore.dev>
In-Reply-To: <412309@nixpkgs.nixlore.dev>
References: <412309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412309/commits/9efb57e500ad4e935059c7cb426c876dcd0b997a
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/greetd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
index 8ef7bd41bbbf..0d1fbeedee25 100644
--- a/pkgs/applications/display-managers/greetd/default.nix
+++ b/pkgs/applications/display-managers/greetd/default.nix
@@ -46,6 +46,7 @@ rustPlatform.buildRustPackage rec {
       Comes with agreety, a simple, text-based greeter.
     '';
     homepage = "https://sr.ht/~kennylevinsen/greetd/";
+    mainProgram = "greetd";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ];
     platforms = platforms.linux;
