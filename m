From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linux-rt: set isLTS
Date: Tue, 03 Dec 2024 21:56:36 +0000
Message-ID: <361573.patch.35f055501783@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573/commits/35f0555017839e5d5347ee4ddef51b73dcda664d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are all LTS kernels
---
 pkgs/os-specific/linux/kernel/linux-rt-5.10.nix | 2 ++
 pkgs/os-specific/linux/kernel/linux-rt-5.15.nix | 2 ++
 pkgs/os-specific/linux/kernel/linux-rt-5.4.nix  | 2 ++
 pkgs/os-specific/linux/kernel/linux-rt-6.1.nix  | 2 ++
 pkgs/os-specific/linux/kernel/linux-rt-6.6.nix  | 2 ++
 5 files changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
index be797faf8c10..c5c7133af0e7 100644
--- a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
@@ -39,6 +39,8 @@ in buildLinux (args // {
     RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
   } // structuredExtraConfig;
 
+  isLTS = true;
+
   extraMeta = extraMeta // {
     inherit branch;
   };
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
index bd48959b2b23..0f0692f4b36e 100644
--- a/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
@@ -40,6 +40,8 @@ in buildLinux (args // {
     RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
   } // structuredExtraConfig;
 
+  isLTS = true;
+
   extraMeta = extraMeta // {
     inherit branch;
   };
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.4.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.4.nix
index 4fa02ec87080..e97b165be91d 100644
--- a/pkgs/os-specific/linux/kernel/linux-rt-5.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rt-5.4.nix
@@ -36,6 +36,8 @@ in buildLinux (args // {
     RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
   } // structuredExtraConfig;
 
+  isLTS = true;
+
   extraMeta = extraMeta // {
     inherit branch;
   };
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
index 4514adffd4a9..59e9cb6da595 100644
--- a/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
@@ -40,6 +40,8 @@ in buildLinux (args // {
     RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
   } // structuredExtraConfig;
 
+  isLTS = true;
+
   extraMeta = extraMeta // {
     inherit branch;
   };
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
index 3f5796cf627f..02f22c39506d 100644
--- a/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
@@ -40,6 +40,8 @@ in buildLinux (args // {
     RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
   } // structuredExtraConfig;
 
+  isLTs = true;
+
   extraMeta = extraMeta // {
     inherit branch;
   };
