From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.postgres-websockets: adopt
Date: Wed, 19 Mar 2025 14:01:52 +0000
Message-ID: <391290.patch.2c63ce9cc0c3@nixpkgs.nixlore.dev>
In-Reply-To: <391290@nixpkgs.nixlore.dev>
References: <391290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391290/commits/2c63ce9cc0c3436999c1bc2666e7591e90fdbe8f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index cdffe605960d..4944e0d982c5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -677,6 +677,7 @@ package-maintainers:
     - warp-systemd
     - amazonka
   wolfgangwalther:
+    - postgres-websockets
     - postgrest
 
 unsupported-platforms:
