From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] OWNERS: Add fabianhjr to hardened kernel
Date: Thu, 07 Nov 2024 08:42:39 +0000
Message-ID: <354173.patch.69bb146aa9cc@nixpkgs.nixlore.dev>
In-Reply-To: <354173@nixpkgs.nixlore.dev>
References: <354173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354173/commits/69bb146aa9cc8fa05efa7441f7f68de1836ab7f7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Widen the scope under pkgs
- Align like other parts of OWNERS file

(cherry picked from commit fddcebd4264c1c10fd0908f3f617e428f65653a0)
---
 ci/OWNERS | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index b90b8b7699b3..c732b9d91c70 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -206,11 +206,11 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/postgresql.nix @thoughtpolice
 
 # Hardened profile & related modules
-/nixos/modules/profiles/hardened.nix @joachifm
-/nixos/modules/security/lock-kernel-modules.nix @joachifm
-/nixos/modules/security/misc.nix @joachifm
-/nixos/tests/hardened.nix @joachifm
-/pkgs/os-specific/linux/kernel/hardened/config.nix @joachifm
+/nixos/modules/profiles/hardened.nix                       @joachifm
+/nixos/modules/security/lock-kernel-modules.nix            @joachifm
+/nixos/modules/security/misc.nix                           @joachifm
+/nixos/tests/hardened.nix                                  @joachifm
+/pkgs/os-specific/linux/kernel/hardened/        @fabianhjr @joachifm
 
 # Home Automation
 /nixos/modules/services/home-automation/home-assistant.nix @mweinelt
