From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: fix --sudo flag completion
Date: Tue, 17 Jun 2025 19:56:33 +0000
Message-ID: <417639.patch.3f464652194a@nixpkgs.nixlore.dev>
In-Reply-To: <417639@nixpkgs.nixlore.dev>
References: <417639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417639/commits/3f464652194a66762282f18fda70f0a62abf8248
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/416616#discussion_r2152893302
---
 pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
index 76be2c98a706..5517c274beb7 100644
--- a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
+++ b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
@@ -35,7 +35,7 @@ _nixos-rebuild() {
     --profile-name -p # name
     --rollback
     --specialisation -c # name
-    --use-sudo
+    --sudo
     --no-ssh-tty
     --build-host # host
     --target-host # host
