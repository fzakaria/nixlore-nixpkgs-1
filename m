From: "Tsunami Noai" <spam@falseblue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add git dependency to taskopen
Date: Wed, 20 Mar 2024 14:52:43 +0000
Message-ID: <297473.patch.d43432a3a751@nixpkgs.nixlore.dev>
In-Reply-To: <297473@nixpkgs.nixlore.dev>
References: <297473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297473/commits/d43432a3a751b9645ea8e9cea39d6c2fe3c5d0d8
X-GitHub-Login: tsunaminoai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/taskopen/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/taskopen/default.nix b/pkgs/applications/misc/taskopen/default.nix
index a95229f7272d..8768b8663a81 100644
--- a/pkgs/applications/misc/taskopen/default.nix
+++ b/pkgs/applications/misc/taskopen/default.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   darwin,
   nim,
+  git,
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "taskopen";
