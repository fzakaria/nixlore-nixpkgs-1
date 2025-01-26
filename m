From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aerc: add maintainers
Date: Sun, 26 Jan 2025 03:55:09 +0000
Message-ID: <376879.patch.9dbe664d61ec@nixpkgs.nixlore.dev>
In-Reply-To: <376879@nixpkgs.nixlore.dev>
References: <376879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376879/commits/9dbe664d61eccf47737264918ff608d168cc9fb2
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index dd8416badbb7..be2f29bd60c4 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -92,7 +92,10 @@ buildGoModule rec {
     description = "Email client for your terminal";
     homepage = "https://aerc-mail.org/";
     changelog = "https://git.sr.ht/~rjarry/aerc/tree/${version}/item/CHANGELOG.md";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      defelo
+      sikmir
+    ];
     mainProgram = "aerc";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
