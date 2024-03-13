From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests: add clevisBcachefs tests to installer-systemd-stage-1 tests
Date: Wed, 13 Mar 2024 23:48:46 +0000
Message-ID: <295736.patch.5afb7f35285a@nixpkgs.nixlore.dev>
In-Reply-To: <295736@nixpkgs.nixlore.dev>
References: <295736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295736/commits/5afb7f35285a91b9808251c3a5120d7300f134dc
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer-systemd-stage-1.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/installer-systemd-stage-1.nix b/nixos/tests/installer-systemd-stage-1.nix
index d10256d91d7f..1dd55dada042 100644
--- a/nixos/tests/installer-systemd-stage-1.nix
+++ b/nixos/tests/installer-systemd-stage-1.nix
@@ -38,6 +38,8 @@
     clevisZfs
     clevisZfsFallback
     gptAutoRoot
+    clevisBcachefs
+    clevisBcachefsFallback
     ;
 
 }
