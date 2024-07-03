From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] moonlight-qt: Add myself as maintainer
Date: Wed, 03 Jul 2024 13:13:59 +0000
Message-ID: <324337.patch.0e7e7da4b71f@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337/commits/0e7e7da4b71fac5652441882081474661635f67d
X-GitHub-Login: arielhernandezmusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonlight-qt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index bf00966e09fc..2e6365653a2f 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -91,6 +91,7 @@ stdenv'.mkDerivation rec {
     homepage = "https://moonlight-stream.org";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
+      azuwis
       luc65r
       zmitchell
     ];
