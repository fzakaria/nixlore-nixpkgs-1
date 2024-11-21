From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mono: set meta.mainProgram
Date: Thu, 21 Nov 2024 23:31:56 +0000
Message-ID: <358022.patch.4d2a2ff20dd9@nixpkgs.nixlore.dev>
In-Reply-To: <358022@nixpkgs.nixlore.dev>
References: <358022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358022/commits/4d2a2ff20dd9c9ac96694261a87ed44fb11a50ea
X-GitHub-Login: UlyssesZh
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
