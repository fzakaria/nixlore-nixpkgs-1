From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.libssh2: add mpscholten as maintainer
Date: Thu, 10 Jul 2025 12:53:14 +0000
Message-ID: <424042.patch.bbfb50fd8943@nixpkgs.nixlore.dev>
In-Reply-To: <424042@nixpkgs.nixlore.dev>
References: <424042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424042/commits/bbfb50fd8943820820bc0f7393726c268a83eccf
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 97ba18e1e88d..597a4a9bd71b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -371,6 +371,7 @@ package-maintainers:
     - pdftotext
     - warp-systemd
     - amazonka
+    - libssh2
   ncfavier:
     - Agda
     - irc-client
