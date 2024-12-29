From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mono: add mainProgram
Date: Sun, 29 Dec 2024 20:50:27 +0000
Message-ID: <369229.patch.49f357445251@nixpkgs.nixlore.dev>
In-Reply-To: <369229@nixpkgs.nixlore.dev>
References: <369229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369229/commits/49f357445251a44c7e3b0e831d10c3c91f60f927
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mono/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
index 34d484830959..d9e34223771c 100644
--- a/pkgs/development/compilers/mono/generic.nix
+++ b/pkgs/development/compilers/mono/generic.nix
@@ -157,5 +157,6 @@ stdenv.mkDerivation rec {
       # https://www.mono-project.com/docs/faq/licensing/
       # https://github.com/mono/mono/blob/main/LICENSE
     ];
+    mainProgram = "mono";
   };
 }
