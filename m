From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! python3.apt-repo: init at 0-unstable-2023-09-27
Date: Sun, 04 Aug 2024 16:44:25 +0000
Message-ID: <332292.patch.1c85e5b79180@nixpkgs.nixlore.dev>
In-Reply-To: <332292@nixpkgs.nixlore.dev>
References: <332292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332292/commits/1c85e5b791806e0b95d02052893c3bb52a3991eb
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apt-repo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/apt-repo/default.nix b/pkgs/development/python-modules/apt-repo/default.nix
index 8aec072f3876..d2be4543fe61 100644
--- a/pkgs/development/python-modules/apt-repo/default.nix
+++ b/pkgs/development/python-modules/apt-repo/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     rev = "0287c59317f9ec8e8edbf7c228665a7010f758e7";
     hash = "sha256-9PA6AIeMXpaDc9g+rYpzwhf4ts3Xb31rvAUgDebTG4A=";
   };
-  passthru.updateScript = unstableGitUpdater {};
+  passthru.updateScript = unstableGitUpdater { };
 
   build-system = [ setuptools ];
   nativeBuildInputs = [ pytestCheckHook ];
