From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: relax pillow dep
Date: Sat, 11 Jan 2025 22:14:11 +0000
Message-ID: <373052.patch.f61971ddefdf@nixpkgs.nixlore.dev>
In-Reply-To: <373052@nixpkgs.nixlore.dev>
References: <373052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373052/commits/f61971ddefdf7caf943e654720e7eb9ee6beeb55
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 1ae97c9d5e46..0f44fd276625 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -63,6 +63,7 @@ python.pkgs.buildPythonApplication rec {
     "cryptography"
     "mashumaro"
     "orjson"
+    "pillow"
     "xmltodict"
   ];
 
