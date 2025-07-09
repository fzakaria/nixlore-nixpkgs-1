From: "Nikhil Singh" <nik.singh710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] choose-gui: add maintainer niksingh710
Date: Wed, 09 Jul 2025 04:57:21 +0000
Message-ID: <423701.patch.2b113e525588@nixpkgs.nixlore.dev>
In-Reply-To: <423701@nixpkgs.nixlore.dev>
References: <423701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423701/commits/2b113e525588837d46654480534636ecc29359c3
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choose-gui/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
index da7d1e6e7be9..810d7fefadef 100644
--- a/pkgs/by-name/ch/choose-gui/package.nix
+++ b/pkgs/by-name/ch/choose-gui/package.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     changelog = "https://github.com/chipsenkbeil/choose/blob/${version}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ heywoodlh ];
+    maintainers = with lib.maintainers; [
+      heywoodlh
+      niksingh710
+    ];
     mainProgram = "choose";
   };
 }
