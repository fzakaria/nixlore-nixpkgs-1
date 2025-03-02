From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildPythonPackage: remove obsolete lib inheritance
Date: Sun, 02 Mar 2025 18:46:30 +0000
Message-ID: <386449.patch.2aa22b5edc43@nixpkgs.nixlore.dev>
In-Reply-To: <386449@nixpkgs.nixlore.dev>
References: <386449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386449/commits/2aa22b5edc43cf04051610c81802e41602a2c9c4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 09420fe778b0..db8fcbb027e2 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -42,7 +42,6 @@ let
     optionals
     optionalAttrs
     hasSuffix
-    escapeShellArgs
     extendDerivation
     head
     splitString
