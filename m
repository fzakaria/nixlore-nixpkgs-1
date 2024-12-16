From: "deinferno" <14363193+deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: enable CONFIG_MEMORY_HOTPLUG_DEFAULT_ONLINE Makes hotplugged memory online by default like on other distros
Date: Mon, 16 Dec 2024 20:33:25 +0000
Message-ID: <365686.patch.6a6d1d12845b@nixpkgs.nixlore.dev>
In-Reply-To: <365686@nixpkgs.nixlore.dev>
References: <365686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365686/commits/6a6d1d12845ba8abc3028902b96731d8dcbb6365
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index f1abc7cab3fe..62c10edee7fe 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1316,6 +1316,7 @@ let
             ACPI_HOTPLUG_CPU = yes;
             ACPI_HOTPLUG_MEMORY = yes;
             MEMORY_HOTPLUG = yes;
+            MEMORY_HOTPLUG_DEFAULT_ONLINE = yes;
             MEMORY_HOTREMOVE = yes;
             HOTPLUG_CPU = yes;
             MIGRATION = yes;
