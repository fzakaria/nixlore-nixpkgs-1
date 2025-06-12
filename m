From: "Masum Reza" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] limine-install: list -> List
Date: Thu, 12 Jun 2025 16:20:46 +0000
Message-ID: <416188.patch.0423def88a8e@nixpkgs.nixlore.dev>
In-Reply-To: <416188@nixpkgs.nixlore.dev>
References: <416188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416188/commits/0423def88a8e23cdee0fc34af2056fbb8f22c6d9
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: programmerlexi <60185691+programmerlexi@users.noreply.github.com>
---
 nixos/modules/system/boot/loader/limine/limine-install.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index afc2e8558284..1992be83d73a 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -463,7 +463,7 @@ def install_bootloader() -> None:
             print("note: boot.loader.limine.biosSupport is set, but device is set to nodev, only the stage 2 bootloader will be installed.", file=sys.stderr)
             return
 
-        limine_deploy_args: list[str] = [limine_binary, 'bios-install', device]
+        limine_deploy_args: List[str] = [limine_binary, 'bios-install', device]
 
         if config('partitionIndex'):
             limine_deploy_args.append(str(config('partitionIndex')))
