From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages.amazonka: add mpscholten as maintainer
Date: Sat, 25 Jan 2025 02:12:14 +0000
Message-ID: <376564.patch.d65f44238f8c@nixpkgs.nixlore.dev>
In-Reply-To: <376564@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564/commits/d65f44238f8c367ee8965e8574dc0e0beadfde14
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index aa539aaee588..0f89dc7de514 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -668,6 +668,7 @@ package-maintainers:
     - smtp-mail
     - pdftotext
     - warp-systemd
+    - amazonka
   wolfgangwalther:
     - postgrest
 
