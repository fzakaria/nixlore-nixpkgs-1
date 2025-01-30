From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pwndbg: 2024.08.29 -> 2025.01.20
Date: Thu, 30 Jan 2025 17:54:21 +0000
Message-ID: <378073.patch.1a3b683f6c5c@nixpkgs.nixlore.dev>
In-Reply-To: <378073@nixpkgs.nixlore.dev>
References: <378073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378073/commits/1a3b683f6c5c3ab7b2373210c36053fdb36032ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwndbg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
index f71117d7497a..7953894566f9 100644
--- a/pkgs/development/python-modules/pwndbg/default.nix
+++ b/pkgs/development/python-modules/pwndbg/default.nix
@@ -21,14 +21,14 @@
 }:
 buildPythonPackage rec {
   pname = "pwndbg";
-  version = "2024.08.29";
+  version = "2025.01.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pwndbg";
     repo = "pwndbg";
-    rev = version;
-    hash = "sha256-mpkUEP0GBwOfbbpogupmDvCo8dkbSGy1YtH8T55rX9g=";
+    tag = version;
+    hash = "sha256-2aoyB+B9qs2/L+KbCxsiGnha+WCJdm/AGmwEr5zB/0E=";
   };
 
   nativeBuildInputs = [
