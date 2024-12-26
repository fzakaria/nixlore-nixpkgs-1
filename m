From: "jurraca" <julienu@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir: modify Elixir license to Apache 2.0
Date: Thu, 26 Dec 2024 16:18:57 +0000
Message-ID: <368372.patch.c510ae1821d7@nixpkgs.nixlore.dev>
In-Reply-To: <368372@nixpkgs.nixlore.dev>
References: <368372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368372/commits/c510ae1821d75679ca3c25855486ccd1e061f864
X-GitHub-Login: jurraca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current license is Eclipse Public license (epl10) which is
incorrect. I suspect this was intended to be Erlang Public License,
which was the license for OTP versions up to OTP 18. Since the minimum
OTP version for Elixir currently is 23, there should be no need to address
per-version license in this case.
---
 pkgs/development/interpreters/elixir/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index e1e14f14dee1..b4b3331ba6da 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation ({
       with hot code upgrades.
     '';
 
-    license = licenses.epl10;
+    license = licenses.asl20;
     platforms = platforms.unix;
     maintainers = teams.beam.members;
   };
