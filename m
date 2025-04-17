From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/61] rPackages.littler: fix build
Date: Thu, 17 Apr 2025 00:50:42 +0000
Message-ID: <399350.patch.2ba9f31f1dfb@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350/commits/2ba9f31f1dfb46db78ad94b74e2b88b18b54c769
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 14895b28cd5a..ba46f8b21dff 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2465,6 +2465,7 @@ let
           bzip2
           icu
           which
+          zstd.dev
         ] ++ attrs.buildInputs;
         postInstall = ''
           install -d $out/bin $out/share/man/man1
