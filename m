From: "German Lashevich" <german.lashevich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myks: add zebradil as maintainer
Date: Sun, 06 Oct 2024 18:29:26 +0000
Message-ID: <346914.patch.a2baa0f9c0cb@nixpkgs.nixlore.dev>
In-Reply-To: <346914@nixpkgs.nixlore.dev>
References: <346914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346914/commits/a2baa0f9c0cb644178931e997e5cee5495fb7171
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myks/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/myks/package.nix b/pkgs/by-name/my/myks/package.nix
index a024ddd8f9c2..58e111777542 100644
--- a/pkgs/by-name/my/myks/package.nix
+++ b/pkgs/by-name/my/myks/package.nix
@@ -49,7 +49,10 @@ buildGoModule rec {
     description = "Configuration framework for Kubernetes applications";
     license = licenses.mit;
     homepage = "https://github.com/mykso/myks";
-    maintainers = [ maintainers.kbudde ];
+    maintainers = [
+      maintainers.kbudde
+      maintainers.zebradil
+    ];
     mainProgram = "myks";
   };
 }
