From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.scipy: fix typo in patch
Date: Sat, 26 Apr 2025 14:53:01 +0000
Message-ID: <402053.patch.0b1bb4cddd53@nixpkgs.nixlore.dev>
In-Reply-To: <402053@nixpkgs.nixlore.dev>
References: <402053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402053/commits/0b1bb4cddd535ae1a57fcc3f7456710c3f827929
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 0093a61fc675..52ad3e6429f4 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -104,7 +104,7 @@ buildPythonPackage {
   # that override globally the `numpy` attribute to point to `numpy_1`.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "numpy>2.0.0,<2.5" numpy
+      --replace-fail "numpy>=2.0.0,<2.5" numpy
   '';
 
   build-system =
