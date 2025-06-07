From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.benchmark: add @momeemt to maintainers
Date: Sat, 07 Jun 2025 07:10:50 +0000
Message-ID: <414669.patch.6822fb279431@nixpkgs.nixlore.dev>
In-Reply-To: <414669@nixpkgs.nixlore.dev>
References: <414669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414669/commits/6822fb279431a3ac4c5d9c4712cedf5b2ab11a19
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/benchmark/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
index 01dac2e3ec26..c039fe966f81 100644
--- a/pkgs/development/ocaml-modules/benchmark/default.nix
+++ b/pkgs/development/ocaml-modules/benchmark/default.nix
@@ -25,5 +25,6 @@ buildDunePackage rec {
     '';
     changelog = "https://raw.githubusercontent.com/Chris00/ocaml-benchmark/refs/tags/v${version}/CHANGES.md";
     license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ momeemt ];
   };
 }
