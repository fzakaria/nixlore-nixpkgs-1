From: "Theo Paris" <theo@tinted.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] boringssl: add theoparis as a maintainer
Date: Tue, 25 Mar 2025 22:44:19 +0000
Message-ID: <393230.patch.711bf82cec54@nixpkgs.nixlore.dev>
In-Reply-To: <393230@nixpkgs.nixlore.dev>
References: <393230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393230/commits/711bf82cec540dbce74861202599dfd2e0d9c348
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boringssl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 628c374cd3a7..78d8f78548a3 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -80,7 +80,10 @@ buildGoModule {
     description = "Free TLS/SSL implementation";
     mainProgram = "bssl";
     homepage = "https://boringssl.googlesource.com";
-    maintainers = [ maintainers.thoughtpolice ];
+    maintainers = [
+      maintainers.thoughtpolice
+      maintainers.theoparis
+    ];
     license = with licenses; [
       openssl
       isc
