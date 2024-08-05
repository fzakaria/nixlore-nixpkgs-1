From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] Update admin package to new commit (rebuild command altered)
Date: Mon, 05 Aug 2024 04:07:14 +0000
Message-ID: <332392.patch.b5302c0a5a19@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/b5302c0a5a19a12ac87bc40fabc5e0219eb745ba
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 repo/pkgs/openmesh/xnode/admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
index e7a1ba511172..b5da14c62f41 100644
--- a/repo/pkgs/openmesh/xnode/admin/default.nix
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -8,8 +8,8 @@ pkgs.python3Packages.buildPythonPackage rec {
   src = pkgs.fetchFromGitHub {
     owner = "Openmesh-Network";
     repo = pname;
-    rev = "d75b6ac1f5bda1429437555e8996d3c6cf290ca7";
-    sha256 = "10dwga1fmlgd9gn6bh5w74zrd7r1q4saqzi5mj8p2673v9js85qj";
+    rev = "43ff75e2cb8aba6203d6bdae8ec5ec4d875b4405";
+    sha256 = "0c7fvv7dw2fha93yqy6z4dnj8b78nq9j56ga0m0iqb7pra1rsni1";
   };
 
   nativeBuildInputs = [
