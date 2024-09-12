From: "Nevil Seong" <nevil.seong@buzzvil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netmask: build on all unix platforms
Date: Thu, 12 Sep 2024 09:41:19 +0000
Message-ID: <341354.patch.e377532955d4@nixpkgs.nixlore.dev>
In-Reply-To: <341354@nixpkgs.nixlore.dev>
References: <341354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341354/commits/e377532955d4f214a675ab6c1204b100399c6565
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netmask/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/netmask/default.nix b/pkgs/tools/networking/netmask/default.nix
index 5939c752dbde..c9b359cb3a2e 100644
--- a/pkgs/tools/networking/netmask/default.nix
+++ b/pkgs/tools/networking/netmask/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tlby/netmask";
     description = "IP address formatting tool";
     license = licenses.gpl2Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.jensbin ];
     mainProgram = "netmask";
   };
