From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pytest-examples: limit platform support
Date: Wed, 22 May 2024 11:07:33 +0000
Message-ID: <313645.patch.825bb8e9e62e@nixpkgs.nixlore.dev>
In-Reply-To: <313645@nixpkgs.nixlore.dev>
References: <313645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313645/commits/825bb8e9e62e669dd0e7a7a4e67ba06f2476e1db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-examples/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
index 2dd2694de270..1b3352b8198a 100644
--- a/pkgs/development/python-modules/pytest-examples/default.nix
+++ b/pkgs/development/python-modules/pytest-examples/default.nix
@@ -70,5 +70,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/pydantic/pytest-examples/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.linux;
   };
 }
