From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] turbovnc.tests: Replace comment link by newer NixOS manual link
Date: Thu, 30 May 2024 02:46:56 +0000
Message-ID: <315775.patch.8b419f7b3d50@nixpkgs.nixlore.dev>
In-Reply-To: <315775@nixpkgs.nixlore.dev>
References: <315775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315775/commits/8b419f7b3d50324797ff800e932d62a5312aade0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 613d50c1d540afd87276d6947886ca95c90cff1e)
---
 nixos/tests/turbovnc-headless-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/turbovnc-headless-server.nix b/nixos/tests/turbovnc-headless-server.nix
index dcb4848592d5..e4eff4f07844 100644
--- a/nixos/tests/turbovnc-headless-server.nix
+++ b/nixos/tests/turbovnc-headless-server.nix
@@ -24,7 +24,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     };
 
     # So that we can ssh into the VM, see e.g.
-    # http://blog.patapon.info/nixos-local-vm/#accessing-the-vm-with-ssh
+    # https://nixos.org/manual/nixos/stable/#sec-nixos-test-port-forwarding
     services.openssh.enable = true;
     users.mutableUsers = false;
     # `test-instrumentation.nix` already sets an empty root password.
