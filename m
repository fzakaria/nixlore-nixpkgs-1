From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 18:42:15 +0000
Message-ID: <382636.patch.1f9f11a562e4@nixpkgs.nixlore.dev>
In-Reply-To: <382636@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636/commits/1f9f11a562e46a986fcf5822fdf773f5e957b872
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pex/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
index 2b1d8f0358ee..b7de16f6b259 100644
--- a/pkgs/development/python-modules/pex/default.nix
+++ b/pkgs/development/python-modules/pex/default.nix
@@ -32,7 +32,6 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       copumpkin
-      phaer
     ];
   };
 }
