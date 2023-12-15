From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/kernel-generic: test hardened 6.6
Date: Fri, 15 Dec 2023 08:42:45 +0000
Message-ID: <274400.patch.e538be6c1ecd@nixpkgs.nixlore.dev>
In-Reply-To: <274400@nixpkgs.nixlore.dev>
References: <274400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274400/commits/e538be6c1ecd1f13baf37edb328a47fefae35548
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa19ae19c9ba88ab3255ca6556b33f602aa85433)
---
 nixos/tests/kernel-generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index 352deb521a47..72d31246b75d 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -31,6 +31,7 @@ let
       linux_5_15_hardened
       linux_6_1_hardened
       linux_6_5_hardened
+      linux_6_6_hardened
       linux_rt_5_4
       linux_rt_5_10
       linux_rt_5_15
