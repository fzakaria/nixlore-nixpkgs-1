From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] lvm2: 2.03.28 -> 2.03.29
Date: Sun, 23 Mar 2025 17:59:17 +0000
Message-ID: <392466.patch.5760fbca8814@nixpkgs.nixlore.dev>
In-Reply-To: <392466@nixpkgs.nixlore.dev>
References: <392466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392466/commits/5760fbca8814995d381064b087d73f2534ddf230
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/lvmteam/lvm2/-/tags/v2_03_29
(cherry picked from commit a047c632be7c76144a99a8d23eb2655503ea311c)
---
 pkgs/os-specific/linux/lvm2/2_03.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/2_03.nix b/pkgs/os-specific/linux/lvm2/2_03.nix
index aa02aeb10457..558f54afadd8 100644
--- a/pkgs/os-specific/linux/lvm2/2_03.nix
+++ b/pkgs/os-specific/linux/lvm2/2_03.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "2.03.28";
-  hash = "sha256-uCK6/2ti3zY4LHF866mKJojrsxvyt2jz/6K21eJVckI=";
+  version = "2.03.29";
+  hash = "sha256-MMU3dstN32v57KKdDCjb+cWsFwwJFUMhITsRw9u1vpw=";
 }
