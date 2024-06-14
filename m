From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] moonlight-qt: Add myself as maintainer
Date: Fri, 14 Jun 2024 07:21:29 +0000
Message-ID: <319743.patch.f3cf3042b94f@nixpkgs.nixlore.dev>
In-Reply-To: <319743@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743/commits/f3cf3042b94f4d16c713a3f9e18f5f3204dcf988
X-GitHub-Login: azuwis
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
