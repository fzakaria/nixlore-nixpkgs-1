From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmospwd: set correct supported platforms
Date: Sat, 18 Nov 2023 23:46:35 +0000
Message-ID: <268402.patch.9a869a8572c9@nixpkgs.nixlore.dev>
In-Reply-To: <268402@nixpkgs.nixlore.dev>
References: <268402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268402/commits/9a869a8572c938ea124daf58b80a66a8ba5b4cfd
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cmospwd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/cmospwd/default.nix b/pkgs/tools/security/cmospwd/default.nix
index db84fb55ba82..969298918055 100644
--- a/pkgs/tools/security/cmospwd/default.nix
+++ b/pkgs/tools/security/cmospwd/default.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.cgsecurity.org/wiki/CmosPwd";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ t4ccer ];
-    platforms = platforms.linux;
+    platforms = platforms.x86_64;
   };
 })
