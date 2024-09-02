From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ssh-openpgp-auth: update comment to refer to nixpkgs-vet
Date: Mon, 02 Sep 2024 22:22:06 +0000
Message-ID: <339119.patch.c67a2a4ec66d@nixpkgs.nixlore.dev>
In-Reply-To: <339119@nixpkgs.nixlore.dev>
References: <339119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339119/commits/c67a2a4ec66ddb81eae12fdb0cc807d3e4dfc9eb
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix b/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix
index d25b12ef6a64..cd90df9cb774 100644
--- a/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix
+++ b/pkgs/by-name/ss/ssh-openpgp-auth/daemon.nix
@@ -1,6 +1,6 @@
 # Ideally, this file would have been placed in
 # pkgs/by-name/ss/sshd-openpgp-auth/package.nix, but since `./generic.nix` is
-# outside of the directory, the nixpkgs-check-by-name test will fail the CI. So
+# outside of the directory, the `nixpkgs-vet` test will fail the CI. So
 # we call this file in all-packages.nix like in the old days.
 { callPackage }:
 
