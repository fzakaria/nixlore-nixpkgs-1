From: "John" <johnramsden@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove maintainer
Date: Sat, 11 Jan 2025 19:56:06 +0000
Message-ID: <373017.patch.d460f87f4e6e@nixpkgs.nixlore.dev>
In-Reply-To: <373017@nixpkgs.nixlore.dev>
References: <373017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373017/commits/d460f87f4e6e84cacb8065764c696df8ee0c0c32
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onboard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 1db2da7e1d48..c384413a352f 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -191,7 +191,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://launchpad.net/onboard";
     description = "Onscreen keyboard useful for tablet PC users and for mobility impaired users";
-    maintainers = with maintainers; [ johnramsden ];
+    maintainers = with maintainers; [ ];
     license = licenses.gpl3;
   };
 }
