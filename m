From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python312Packages.orbax-checkpoint: add back missing dependency importlib-resources
Date: Sun, 08 Dec 2024 17:48:52 +0000
Message-ID: <363303.patch.0623befb74bb@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/0623befb74bb8b9e35f80b5f18d59b318355dbe8
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orbax-checkpoint/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 5c815f85dd80..3f84d9b6367b 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -11,6 +11,7 @@
   # dependencies
   etils,
   humanize,
+  importlib-resources,
   jax,
   msgpack,
   nest-asyncio,
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     absl-py
     etils
     humanize
+    importlib-resources
     jax
     msgpack
     nest-asyncio
