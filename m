From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.finitude: add changelog to meta
Date: Sun, 12 Jan 2025 11:28:36 +0000
Message-ID: <373149.patch.8a080ce71d09@nixpkgs.nixlore.dev>
In-Reply-To: <373149@nixpkgs.nixlore.dev>
References: <373149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373149/commits/8a080ce71d09293f154acad261c4e76d488cff49
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/finitude/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/finitude/default.nix b/pkgs/development/python-modules/finitude/default.nix
index 6c4ddd2c8c0e..dbc2a6282c81 100644
--- a/pkgs/development/python-modules/finitude/default.nix
+++ b/pkgs/development/python-modules/finitude/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python module to get data from ABCD bus (RS-485) used by Carrier Infinity and Bryant Evolution HVAC systems";
     homepage = "https://github.com/dulitz/finitude";
+    changelog = "https://github.com/dulitz/finitude/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
