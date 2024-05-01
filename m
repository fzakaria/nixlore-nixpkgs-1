From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.uart-devices: set to linux
Date: Wed, 01 May 2024 07:25:32 +0000
Message-ID: <308195.patch.04f503bbdda1@nixpkgs.nixlore.dev>
In-Reply-To: <308195@nixpkgs.nixlore.dev>
References: <308195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308195/commits/04f503bbdda109a894f3999025628b51c357f755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uart-devices/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/uart-devices/default.nix b/pkgs/development/python-modules/uart-devices/default.nix
index 171bf2b66001..7859d5ce32d1 100644
--- a/pkgs/development/python-modules/uart-devices/default.nix
+++ b/pkgs/development/python-modules/uart-devices/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/bdraco/uart-devices/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.linux;
   };
 }
