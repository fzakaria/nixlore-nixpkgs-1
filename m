From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! python3.apt-repo: init at 0-unstable-2023-09-27
Date: Sun, 04 Aug 2024 16:44:24 +0000
Message-ID: <332292.patch.80aca75fa8ba@nixpkgs.nixlore.dev>
In-Reply-To: <332292@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292/commits/80aca75fa8ba2d0802f00ad71db864cfc910f465
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apt-repo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
index b2b2a831c32a..8aec072f3876 100644
--- a/pkgs/development/python-modules/apt-repo/default.nix
+++ b/pkgs/development/python-modules/apt-repo/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   passthru.updateScript = unstableGitUpdater {};
 
   build-system = [ setuptools ];
+  nativeBuildInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "apt_repo" ];
 
