From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.hy: remove thiagokokada from maintainers
Date: Fri, 15 Nov 2024 12:48:32 +0000
Message-ID: <356167.patch.a0263f8173f0@nixpkgs.nixlore.dev>
In-Reply-To: <356167@nixpkgs.nixlore.dev>
References: <356167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356167/commits/a0263f8173f070995779a76d68ea2489caeb1ed9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/hy/default.nix b/pkgs/development/python-modules/hy/default.nix
index a07181cdcd2e..c49c8d6ca5e4 100644
--- a/pkgs/development/python-modules/hy/default.nix
+++ b/pkgs/development/python-modules/hy/default.nix
@@ -66,7 +66,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       mazurel
       nixy
-      thiagokokada
     ];
   };
 }
