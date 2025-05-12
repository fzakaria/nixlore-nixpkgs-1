From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidev: fix formatting
Date: Mon, 12 May 2025 16:30:01 +0000
Message-ID: <406497.patch.3b0f24a2534e@nixpkgs.nixlore.dev>
In-Reply-To: <406497@nixpkgs.nixlore.dev>
References: <406497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406497/commits/3b0f24a2534e0d63dcfcaff29309fd66e1f8cb0d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spidev/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/spidev/default.nix b/pkgs/development/python-modules/spidev/default.nix
index aaa0db17b597..346ebc5a60e6 100644
--- a/pkgs/development/python-modules/spidev/default.nix
+++ b/pkgs/development/python-modules/spidev/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   version = "3.7";
   pyproject = true;
 
-
   src = fetchFromGitHub {
     owner = "doceme";
     repo = "py-spidev";
