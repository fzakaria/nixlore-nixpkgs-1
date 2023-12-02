From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Balatro demo not working on NixOS steam via Proton
Date: Sat, 02 Dec 2023 12:15:59 +0000
Message-ID: <268518.c1837134706@nixpkgs.nixlore.dev>
In-Reply-To: <268518@nixpkgs.nixlore.dev>
References: <268518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268518#issuecomment-1837134706
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem with Satisfactory  I also don't know how to debug this I'll be looking for other people having the same issue with 

```
pressure-vessel-wrap[54981]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[54981]: W: Found more than one possible libdrm data directory from provider
/nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gio/modules/libgvfsdbus.so
/nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiolibproxy.so
/nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_source_set_static_name
Failed to load module: /nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognutls.so
/nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognomeproxy.so
bwrap: Can't bind mount /oldroot/etc/group on /newroot/etc/group: Unable to mount source on destination: No such file or directory
/bin/sh\0-c\0/home/zeri/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=526870 -- /home/zeri/.local/share/Steam/ubuntu12_32/steam-launch-wrapper -- '/home/zeri/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier'/_v2-entry-point --verb=waitforexitandrun -- '/home/zeri/.local/share/Steam/steamapps/common/Proton 7.0'/proton waitforexitandrun  '/home/zeri/.local/share/Steam/steamapps/common/Satisfactory/FactoryGame.exe' -NO_EOS_OVERLAY -vulkan\0
chdir "/home/zeri/.local/share/Steam/steamapps/common/Satisfactory"
ERROR: ld.so: object '/home/zeri/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/zeri/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
ERROR: ld.so: object '/home/zeri/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/zeri/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/zeri/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pressure-vessel-wrap[55094]: W: "/run/current-system/sw/bin/getent" is unlikely to appear in "/run/host"
pressure-vessel-wrap[55094]: W: Found more than one possible libdrm data directory from provider
/nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
Failed to load module: /nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/lkv8n0yi63dn2b38abrwzkarg8n0901b-gvfs-1.52.1/lib/gio/modules/libgvfsdbus.so
/nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiolibproxy.so
/nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_source_set_static_name
Failed to load module: /nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognutls.so
/nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/phjy9jcaglcwy755wk7f8nmbh97rkjpl-glib-networking-2.78.0/lib/gio/modules/libgiognomeproxy.so
bwrap: Can't bind mount /oldroot/etc/group on /newroot/etc/group: Unable to mount source on destination: No such file or directory
Uploaded AppInterfaceStats to Steam
```

I think that's the problem:
```
/nix/store/bhynrw9xbvgwhs0xc61wm7c5iwhbph4j-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_assertion_message_cmpint
```
