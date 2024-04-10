From: "Samuel Tschiedel" <431708+aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msgpack-tools: include darwin
Date: Wed, 10 Apr 2024 18:01:30 +0000
Message-ID: <303169.patch.2a30fa8ccbfe@nixpkgs.nixlore.dev>
In-Reply-To: <303169@nixpkgs.nixlore.dev>
References: <303169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303169/commits/2a30fa8ccbfe463f8c792ab91bd194b9772d3ec9
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/msgpack-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/msgpack-tools/default.nix b/pkgs/development/tools/msgpack-tools/default.nix
index a7b3c36d87b2..5b3bc7b1472c 100644
--- a/pkgs/development/tools/msgpack-tools/default.nix
+++ b/pkgs/development/tools/msgpack-tools/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Command-line tools for converting between MessagePack and JSON";
     homepage = "https://github.com/ludocode/msgpack-tools";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ alibabzo ];
   };
 }
