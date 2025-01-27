From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] home-assistant: relax various dependencies
Date: Mon, 27 Jan 2025 09:03:41 +0000
Message-ID: <377253.patch.14ec6fa6502c@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/14ec6fa6502c695c587cd66375d0bdfbf6b2cfbb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index a2c2d4b5d9a4..50c36d93f24e 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -330,19 +330,23 @@ python.pkgs.buildPythonApplication rec {
     "bcrypt"
     "ciso8601"
     "cryptography"
-    "jinja2"
+    "fnv-hash-fast"
     "hass-nabucasa"
     "httpx"
+    "jinja2"
     "orjson"
     "pillow"
     "pyjwt"
     "pyopenssl"
     "pyyaml"
     "requests"
+    "securetar"
     "sqlalchemy"
     "typing-extensions"
+    "ulid-transform"
     "urllib3"
     "uv"
+    "voluptuous-openapi"
     "yarl"
   ];
 
