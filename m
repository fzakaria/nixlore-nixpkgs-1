From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.datamodel-code-generator: remove unused parameter
Date: Mon, 31 Mar 2025 08:02:47 +0000
Message-ID: <394838.patch.5740a81ac6a5@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838/commits/5740a81ac6a537d27c0c99bcee928b0943810cee
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datamodel-code-generator/default.nix          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 46c8c309579b..d247304b8ee2 100755
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -19,7 +19,6 @@
   pytest-mock,
   pytestCheckHook,
   pydantic,
-  python3,
   pyyaml,
   toml,
 }:
