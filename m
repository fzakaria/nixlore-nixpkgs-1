From: "abeltavares" <abel.tavares@conti-engineering.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pipenv: 2024.2.0 -> 2024.4.0
Date: Fri, 21 Feb 2025 10:08:40 +0000
Message-ID: <383880.patch.9a1463a076a9@nixpkgs.nixlore.dev>
In-Reply-To: <383880@nixpkgs.nixlore.dev>
References: <383880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383880/commits/9a1463a076a96c48183da7a3b93fdea6866e48f2
X-GitHub-Login: abeltavares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipenv/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
index eada77a14907..0d6c9c0067f0 100644
--- a/pkgs/by-name/pi/pipenv/package.nix
+++ b/pkgs/by-name/pi/pipenv/package.nix
@@ -31,14 +31,14 @@ let
 in
 buildPythonApplication rec {
   pname = "pipenv";
-  version = "2024.2.0";
+  version = "2024.4.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "pipenv";
     tag = "v${version}";
-    hash = "sha256-5gq1kXVNAMH/AeovpUStcZffXN4GfXj3wJ7lW4qebRM=";
+    hash = "sha256-SyRkOKZ1q1j37hqdkNkEZI5e/WbBgLL5iglrvT2V5Fs=";
   };
 
   env.LC_ALL = "en_US.UTF-8";
@@ -68,6 +68,7 @@ buildPythonApplication rec {
     mock
     pytestCheckHook
     pytest-xdist
+    pytest-cov
     pytz
     requests
   ];
