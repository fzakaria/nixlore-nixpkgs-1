From: =?utf-8?q?Luk=C3=A1=C5=A1_Kucharczyk?= <lukas@kucharczyk.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deemix: change homepage
Date: Mon, 29 Jul 2024 13:50:09 +0000
Message-ID: <330867.patch.6b340c80e6f0@nixpkgs.nixlore.dev>
In-Reply-To: <330867@nixpkgs.nixlore.dev>
References: <330867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330867/commits/6b340c80e6f062fc1797a8b50b5e61e604701582
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deemix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/deemix/default.nix b/pkgs/development/python-modules/deemix/default.nix
index 6e2c89df3a19..40ee84f52aa2 100644
--- a/pkgs/development/python-modules/deemix/default.nix
+++ b/pkgs/development/python-modules/deemix/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Deezer downloader built from the ashes of Deezloader Remix";
     mainProgram = "deemix";
-    homepage = "https://git.freezerapp.xyz/RemixDev/deemix-py";
+    homepage = "https://gitlab.com/RemixDev/deemix-py";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ natto1784 ];
   };
