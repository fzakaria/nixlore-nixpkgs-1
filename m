From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pex: drop phaer from maintainers
Date: Mon, 17 Feb 2025 00:07:52 +0000
Message-ID: <382697.patch.4895cc33bb06@nixpkgs.nixlore.dev>
In-Reply-To: <382697@nixpkgs.nixlore.dev>
References: <382697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382697/commits/4895cc33bb06405c506ebcbc7ac0222314dda04d
X-GitHub-Login: bengsparks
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
