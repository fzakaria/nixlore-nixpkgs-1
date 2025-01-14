From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigpemu: update at 1.17
Date: Tue, 14 Jan 2025 21:45:37 +0000
Message-ID: <373861.patch.4d2c8943e0d8@nixpkgs.nixlore.dev>
In-Reply-To: <373861@nixpkgs.nixlore.dev>
References: <373861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373861/commits/4d2c8943e0d8173e28c0fb9b7f1f9bb994290f7b
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigpemu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bigpemu/package.nix b/pkgs/by-name/bi/bigpemu/package.nix
index 57fadfd0ffb5..a42e6d0a4ded 100644
--- a/pkgs/by-name/bi/bigpemu/package.nix
+++ b/pkgs/by-name/bi/bigpemu/package.nix
@@ -46,6 +46,7 @@ buildFHSEnv {
     SDL2
   ];
   runScript = "${bigpemu-unwrapped}/bin/bigpemu";
+  meta = meta;
   passthru = {
     unwrapped = bigpemu-unwrapped;
     updateScript = ./update.sh;
