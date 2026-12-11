From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nicotine-plus: Segmentation fault (crash at startup)
Date: Fri, 11 Dec 2026 21:49:06 +0000
Message-ID: <601042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601042
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

nicotine crashes at startup

### Steps to reproduce

Launch the program

### Minimal reproducer
```nix

```
### Expected behaviour

The program should launch

### Screenshots

_No response_

### Relevant log output
```console
[2026-12-09 11:58:26] Loading Python 3.14.10
[2026-12-09 11:58:26] Loading Nicotine+ 3.3.11
[2026-12-09 11:58:29] Loading plugin system
[2026-12-09 11:58:29] Loaded plugin Nicotine+ Commands
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Setting up commands
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-backup added <bound method Plugin.backup_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.backup_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-check-update added <bound method BasePlugin.check_update of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method BasePlugin.check_update of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-help added <bound method BasePlugin.help of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method BasePlugin.help of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-list-backups added <bound method Plugin.list_backups of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.list_backups of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-open added <bound method Plugin.open of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.open of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-open-playlist added <bound method Plugin.open_playlist of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.open_playlist of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-rebuild-page added <bound method Plugin.rebuild_page_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.rebuild_page_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-rebuild-playlist added <bound method Plugin.rebuild_playlist_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.rebuild_playlist_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-rebuild added <bound method Plugin.rebuild_stats_output_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.rebuild_stats_output_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-reload added <bound method BasePlugin.reload of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method BasePlugin.reload of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-reset added <bound method Plugin.reset of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.reset of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-reset-abort added <bound method Plugin.reset_abort of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.reset_abort of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-reset-confirm added <bound method Plugin.reset_confirm of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.reset_confirm of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-restore added <bound method Plugin.restore of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method Plugin.restore of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Command up-verbose added <bound method BasePlugin.verbose of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, <bound method BasePlugin.verbose of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Commands setup complete: {'up-backup': {'callback': <bound method Plugin.backup_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Create a backup of the statistics'}, 'up-check-update': {'callback': <bound method BasePlugin.check_update of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Check for updates\n\n.. versionchanged:: 0.3.6 Show window if no updates are available\n\n.. versionchanged:: 0.5.0 Always show the update window not only on the first run\n'}, 'up-help': {'callback': <bound method BasePlugin.help of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Show help for the plugin commands'}, 'up-list-backups': {'callback': <bound method Plugin.list_backups of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'List all backups'}, 'up-open': {'callback': <bound method Plugin.open of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Open the statistics page', 'aliases': ['stats']}, 'up-open-playlist': {'callback': <bound method Plugin.open_playlist of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Open the top 25 uploads playlist file', 'aliases': ['play']}, 'up-rebuild-page': {'callback': <bound method Plugin.rebuild_page_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Rebuild the statistics page\n\nArgs:\n    user_threshold (:obj:`int`, optional): User threshold\n    file_threshold (:obj:`int`, optional): File threshold\n', 'parameters': ['[user threshold]', '[file threshold]']}, 'up-rebuild-playlist': {'callback': <bound method Plugin.rebuild_playlist_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Rebuild the playlist file'}, 'up-rebuild': {'callback': <bound method Plugin.rebuild_stats_output_cmd of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Rebuild the statistics page and playlist file\n\nArgs:\n    user_threshold (:obj:`int`, optional): User threshold\n    file_threshold (:obj:`int`, optional): File threshold\n', 'parameters': ['[user threshold]', '[file threshold]']}, 'up-reload': {'callback': <bound method BasePlugin.reload of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Reload the plugin'}, 'up-reset': {'callback': <bound method Plugin.reset of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Start the reset process'}, 'up-reset-abort': {'callback': <bound method Plugin.reset_abort of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Cancel the reset process'}, 'up-reset-confirm': {'callback': <bound method Plugin.reset_confirm of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Create a backup and reset the statistics'}, 'up-restore': {'callback': <bound method Plugin.restore of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Restore the latest backup\n\nArgs:\n    file (:obj:`str`, optional): Backup file to restore. Default is None.\n', 'parameters': ['[backup file]']}, 'up-verbose': {'callback': <bound method BasePlugin.verbose of <upload_stats.plugin.Plugin object at 0x7c44e74f52b0>>, 'description': 'Toggle verbose logging'}}
[2026-12-09 11:58:29] Upload Statistics - DEBUG - Initializing plugin
[2026-12-09 11:58:29] Upload Statistics - INFO - Running Upload Statistics plugin version 3.2.1 on Nicotine+ 3.3.11 with Python 3.14.10 (main, Oct 25 2026, 17:12:00) [GCC 16.2.0]
[2026-12-09 11:58:29] AutoUpdate (ca5f185b) - INFO - Created
[2026-12-09 11:58:29] AutoUpdate (ca5f185b) - INFO - Started
[2026-12-09 11:58:29] SettingsWatcher (fdc981dc) - INFO - Created
[2026-12-09 11:58:29] AutoUpdate (ca5f185b) - DEBUG - Running
[2026-12-09 11:58:29] SettingsWatcher (fdc981dc) - INFO - Started
[2026-12-09 11:58:29] Upload Statistics - INFO - Running version 3.2.1
[2026-12-09 11:58:29] Upload Statistics - INFO - Loading statistics from "/home/user/.local/share/nicotine/plugins/upload_stats/build/stats.json"
[2026-12-09 11:58:29] AutoBuilder (8d060b91) - INFO - Created
[2026-12-09 11:58:29] AutoBackup (55c4479e) - INFO - Created
[2026-12-09 11:58:29] Upload Statistics - INFO - Loading statistics from "/home/user/.local/share/nicotine/plugins/upload_stats/build/stats.json"
[2026-12-09 11:58:29] AutoBuilder (8d060b91) - INFO - Started
[2026-12-09 11:58:29] AutoBuilder (8d060b91) - DEBUG - Running
[2026-12-09 11:58:29] Upload Statistics - INFO - Rebuilding playlist with top 25 uploads
[2026-12-09 11:58:29] AutoBackup (55c4479e) - INFO - Started
[2026-12-09 11:58:29] AutoBackup (55c4479e) - DEBUG - Running
[2026-12-09 11:58:29] Upload Statistics - INFO - Automatic backup triggered
[2026-12-09 11:58:29] Upload Statistics - INFO - Creating a backup for "auto"
[2026-12-09 11:58:29] Loaded plugin Upload Statistics
[2026-12-09 11:58:29] Upload Statistics - INFO - Playlist generated and saved to "/home/user/.local/share/nicotine/plugins/upload_stats/build/playlist.m3u"
[2026-12-09 11:58:29] Upload Statistics - INFO - Rebuilding statistics page
[2026-12-09 11:58:29] Upload Statistics - INFO - Created a backup at "/home/user/.local/share/nicotine/plugins/upload_stats/build/backups/stats-auto-2026_37_11-22_37_29.json"
[2026-12-09 11:58:29] Loading GTK 4.24.1
[2026-12-09 11:58:29] Listening on port: 2234
[2026-12-09 11:58:29] Connecting to server.slsknet.org:2242
Fatal Python error: Segmentation fault

Thread 0x00007c44c9ed96c0 [AutoBackup] (most recent call first):
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 376 in wait
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 671 in wait
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/threading.py", line 179 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Thread 0x00007c44caeda6c0 [AutoBuilder] (most recent call first):
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/ssl.py", line 1149 in read
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/ssl.py", line 1315 in recv_into
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/socket.py", line 729 in readinto
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/http/client.py", line 304 in _read_status
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/http/client.py", line 343 in begin
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/http/client.py", line 1478 in getresponse
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/urllib/request.py", line 1337 in do_open
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/urllib/request.py", line 1381 in https_open
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/urllib/request.py", line 464 in _call_chain
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/urllib/request.py", line 504 in _open
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/urllib/request.py", line 487 in open
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/urllib/request.py", line 187 in urlopen
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/requests.py", line 161 in get
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/base.py", line 401 in _check_update
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/plugin.py", line 518 in build_html
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/plugin.py", line 467 in rebuild_page
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/plugin.py", line 416 in rebuild_stats_output
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/threading.py", line 185 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Thread 0x00007c44cbedb6c0 [SettingsWatcher] (most recent call first):
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 376 in wait
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 671 in wait
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/threading.py", line 179 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Thread 0x00007c44e9ffd6c0 [AutoUpdate] (most recent call first):
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/ssl.py", line 1149 in read
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/ssl.py", line 1315 in recv_into
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/socket.py", line 729 in readinto
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/http/client.py", line 667 in _safe_read
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/http/client.py", line 510 in read
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/requests.py", line 121 in raw
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/requests.py", line 132 in content
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/requests.py", line 143 in json
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/base.py", line 406 in _check_update
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/base.py", line 350 in _automatic_update_check
  File "/home/user/.local/share/nicotine/plugins/upload_stats/upload_stats/npc/npc/threading.py", line 185 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Thread 0x00007c44eaffe6c0 [NetworkThread] (most recent call first):
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/selectors.py", line 452 in select
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/slskproto.py", line 2642 in _process_ready_sockets
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/slskproto.py", line 2862 in _loop
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/slskproto.py", line 2876 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Thread 0x00007c44ebfff6c0 [SchedulerThread] (most recent call first):
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/events.py", line 363 in _run_scheduler
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1025 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Thread 0x00007c44f1ffd6c0 [CLIInputProcess] (most recent call first):
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/cli.py", line 90 in _handle_prompt
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/cli.py", line 56 in run
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1083 in _bootstrap_inner
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/threading.py", line 1045 in _bootstrap

Current thread 0x00007c4540f42780 [nicotine] (most recent call first):
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/gtkgui/widgets/textview.py", line 129 in scroll_bottom
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/gtkgui/widgets/textview.py", line 366 in on_adjustment_upper_changed
  File "/nix/store/c2z0q783s80x8h9nz49la18xacx7sbp4-python3.14-pygobject-3.58.1/lib/python3.14/site-packages/gi/overrides/Gio.py", line 139 in run
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/gtkgui/application.py", line 135 in run
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/gtkgui/__init__.py", line 163 in run
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/lib/python3.14/site-packages/pynicotine/__init__.py", line 230 in run
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/bin/..nicotine-wrapped-wrapped", line 36 in load_module
  File "/nix/store/gns7g92jxjhq57ajnd27w8nbx5gjv761-nicotine-plus-3.3.11/bin/..nicotine-wrapped-wrapped", line 53 in <module>

Current thread's C stack trace (most recent call first):
  Binary file "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/libpython3.14.so.1.0", at _Py_DumpStack+0x49 [0x7c4540ba3359]
  Binary file "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/libpython3.14.so.1.0", at +0x3c569c [0x7c4540bc569c]
  Binary file "/nix/store/fnbham638axrrfpkmkhrmkhs50d76cyh-glibc-2.44-79/lib/libc.so.6", at +0x429f0 [0x7c45404429f0]
  Binary file "/nix/store/hgzccglm9jkdc84z9yprcx0fw6h5g4la-gtk4-4.24.1/lib/libgtk-4.so.1", at gdk_x11_surface_get_xid+0x0 [0x7c4539dc90a0]
  Binary file "/run/current-system/sw/lib/gtk-4.0/4.0.0/immodules/libim-ibus.so", at +0x50a3 [0x7c45386810a3]
  Binary file "/run/current-system/sw/lib/gtk-4.0/4.0.0/immodules/libim-ibus.so", at +0x594d [0x7c453868194d]
  Binary file "/nix/store/hgzccglm9jkdc84z9yprcx0fw6h5g4la-gtk4-4.24.1/lib/libgtk-4.so.1", at +0x3036ff [0x7c4539b036ff]
  Binary file "/nix/store/hgzccglm9jkdc84z9yprcx0fw6h5g4la-gtk4-4.24.1/lib/libgtk-4.so.1", at +0x30652b [0x7c4539b0652b]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at g_closure_invoke+0x1c4 [0x7c453f36c7e4]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at +0x2f6c9 [0x7c453f3836c9]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at +0x31260 [0x7c453f385260]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at g_signal_emit_valist+0x34 [0x7c453f38a884]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at g_signal_emit+0x8f [0x7c453f38a94f]
  Binary file "/nix/store/hgzccglm9jkdc84z9yprcx0fw6h5g4la-gtk4-4.24.1/lib/libgtk-4.so.1", at +0x127790 [0x7c4539927790]
  Binary file "/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib/libffi.so.8", at +0xe052 [0x7c453fc9e052]
  Binary file "/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib/libffi.so.8", at +0xaad9 [0x7c453fc9aad9]
  Binary file "/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib/libffi.so.8", at ffi_call+0x165 [0x7c453fc9c4b5]
  Binary file "/nix/store/c2z0q783s80x8h9nz49la18xacx7sbp4-python3.14-pygobject-3.58.1/lib/python3.14/site-packages/gi/_gi.cpython-314-x86_64-linux-gnu.so", at +0x34377 [0x7c453f5a0377]
  Binary file "/nix/store/c2z0q783s80x8h9nz49la18xacx7sbp4-python3.14-pygobject-3.58.1/lib/python3.14/site-packages/gi/_gi.cpython-314-x86_64-linux-gnu.so", at +0x36568 [0x7c453f5a2568]
  Binary file "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/libpython3.14.so.1.0", at +0x111f4b [0x7c4540911f4b]
  Binary file "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/libpython3.14.so.1.0", at _PyEval_EvalFrameDefault+0x5f47 [0x7c4540acbc87]
  Binary file "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/libpython3.14.so.1.0", at +0x2d7cf4 [0x7c4540ad7cf4]
  Binary file "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/libpython3.14.so.1.0", at +0x118539 [0x7c4540918539]
  Binary file "/nix/store/c2z0q783s80x8h9nz49la18xacx7sbp4-python3.14-pygobject-3.58.1/lib/python3.14/site-packages/gi/_gi.cpython-314-x86_64-linux-gnu.so", at +0x32cde [0x7c453f59ecde]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at g_closure_invoke+0x1c4 [0x7c453f36c7e4]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at +0x2f6c9 [0x7c453f3836c9]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at +0x31260 [0x7c453f385260]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at g_signal_emit_valist+0x34 [0x7c453f38a884]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at g_signal_emit+0x8f [0x7c453f38a94f]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at +0x1d604 [0x7c453f371604]
  Binary file "/nix/store/hgzccglm9jkdc84z9yprcx0fw6h5g4la-gtk4-4.24.1/lib/libgtk-4.so.1", at +0x1276a0 [0x7c45399276a0]
  Binary file "/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib/libgobject-2.0.so.0", at +0x20659 [0x7c453f374659]
  <truncated rest of calls>

Extension modules: gi._gi, cairo._cairo, gi._gi_cairo (total: 3)
Segmentation fault         (core dumped) nicotine
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.1731.4d32be5ef474`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11"`
 - nixpkgs: `/nix/store/l6qqfzzlvabirax5hyvqns8bvnh88c69-nixos-26.11/nixos`

### Notify maintainers

@klntsky @amadaluzia

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601042
