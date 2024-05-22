From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyais: limit platform support
Date: Wed, 22 May 2024 10:33:04 +0000
Message-ID: <313636.patch.4b8210165d6f@nixpkgs.nixlore.dev>
In-Reply-To: <313636@nixpkgs.nixlore.dev>
References: <313636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313636/commits/4b8210165d6f51f0c758619b06749456c45e9c2e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyais/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyais/default.nix b/pkgs/development/python-modules/pyais/default.nix
index 2070b0616cb1..d46223f83adb 100644
--- a/pkgs/development/python-modules/pyais/default.nix
+++ b/pkgs/development/python-modules/pyais/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/M0r13n/pyais/blob/${version}/CHANGELOG.txt";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.linux;
   };
 }
