From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.warp-systemd: set maintainer to mpscholten
Date: Thu, 23 Jan 2025 18:04:06 +0000
Message-ID: <376183.patch.ce5904d2d6df@nixpkgs.nixlore.dev>
In-Reply-To: <376183@nixpkgs.nixlore.dev>
References: <376183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376183/commits/ce5904d2d6df776dfc49bf00122a564ef4e11f97
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index b53bedadfd3b..aa539aaee588 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -667,6 +667,7 @@ package-maintainers:
     - minio-hs
     - smtp-mail
     - pdftotext
+    - warp-systemd
   wolfgangwalther:
     - postgrest
 
