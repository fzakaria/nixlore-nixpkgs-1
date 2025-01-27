From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetryPlugins.poetry-plugin-up: unflag broken
Date: Mon, 27 Jan 2025 23:19:09 +0000
Message-ID: <377436.patch.8ea431d84d6a@nixpkgs.nixlore.dev>
In-Reply-To: <377436@nixpkgs.nixlore.dev>
References: <377436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377436/commits/8ea431d84d6a69e3e8a0a6e67b7f1c4d37b4a419
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix
index 16c895df56c2..d017054aaeb1 100644
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-up.nix
@@ -43,7 +43,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/MousaZeidBaker/poetry-plugin-up/releases/tag/${version}";
     license = licenses.mit;
     maintainers = [ maintainers.k900 ];
-    # https://github.com/MousaZeidBaker/poetry-plugin-up/pull/70
-    broken = lib.versionAtLeast poetry.version "2";
   };
 }
