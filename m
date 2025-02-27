From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/nscd: fix typo
Date: Thu, 27 Feb 2025 18:21:39 +0000
Message-ID: <385607.patch.045211b428da@nixpkgs.nixlore.dev>
In-Reply-To: <385607@nixpkgs.nixlore.dev>
References: <385607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385607/commits/045211b428da7449b35a376deeee2bad9bbd773a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nscd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nscd.nix b/nixos/tests/nscd.nix
index 393c97f61095..75e478725d49 100644
--- a/nixos/tests/nscd.nix
+++ b/nixos/tests/nscd.nix
@@ -4,7 +4,7 @@ import ./make-test-python.nix (
     # build a getent that itself doesn't see anything in /etc/hosts and
     # /etc/nsswitch.conf, by using libredirect to steer its own requests to
     # /dev/null.
-    # This means is /has/ to go via nscd to actuallly resolve any of the
+    # This means is /has/ to go via nscd to actually resolve any of the
     # additionally configured hosts.
     getent' = pkgs.writeScript "getent-without-etc-hosts" ''
       export NIX_REDIRECTS=/etc/hosts=/dev/null:/etc/nsswitch.conf=/dev/null
