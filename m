From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix broken link to linux-kernels.nix The link in the pkgs/os-specific/linux/kernel/README.md now points to linux-kernels.nix points to pkgs/top-level/linux-kernels.nix
Date: Fri, 09 Aug 2024 21:45:27 +0000
Message-ID: <333540.patch.c33582735c76@nixpkgs.nixlore.dev>
In-Reply-To: <333540@nixpkgs.nixlore.dev>
References: <333540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333540/commits/c33582735c76abe6eadd9a03bc444bb0648266fa
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/README.md b/pkgs/os-specific/linux/kernel/README.md
index 84fb05fc07a2..f46e7acf0218 100644
--- a/pkgs/os-specific/linux/kernel/README.md
+++ b/pkgs/os-specific/linux/kernel/README.md
@@ -2,7 +2,7 @@
 
 1.  Copy the old Nix expression (e.g., `linux-2.6.21.nix`) to the new one (e.g., `linux-2.6.22.nix`) and update it.
 
-2.  Add the new kernel to the `kernels` attribute set in [`linux-kernels.nix`](./linux-kernels.nix) (e.g., create an attribute `kernel_2_6_22`).
+2.  Add the new kernel to the `kernels` attribute set in [`linux-kernels.nix`](../../../top-level/linux-kernels.nix) (e.g., create an attribute `kernel_2_6_22`).
 
 3.  Update the kernel configuration:
 
