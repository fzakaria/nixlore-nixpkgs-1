From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernels.linux_lqx: fix build by removing SCHED_CLASS_EXT option
Date: Mon, 16 Dec 2024 12:35:59 +0000
Message-ID: <365585.patch.1422d4bc9d06@nixpkgs.nixlore.dev>
In-Reply-To: <365585@nixpkgs.nixlore.dev>
References: <365585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365585/commits/1422d4bc9d0601c988b4f4d577b3ac95e69a054d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98b7c502797c5769513e62b8a023c0e16d75a8d2)
---
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
index 9a5b34e742ad..2b4a130467ea 100644
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/zen-kernels.nix
@@ -124,6 +124,7 @@ let
             PSI = lib.mkForce (option no);
             RT_GROUP_SCHED = lib.mkForce (option no);
             SCHED_AUTOGROUP = lib.mkForce (option no);
+            SCHED_CLASS_EXT = lib.mkForce (option no);
             SCHED_CORE = lib.mkForce (option no);
             UCLAMP_TASK = lib.mkForce (option no);
             UCLAMP_TASK_GROUP = lib.mkForce (option no);
