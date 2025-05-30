From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_apx-gui:_Failed_to_execute_child_process_=E2=80=9Capx?= =?utf-8?q?=E2=80=9D:_Failed_to_execve:_No_such_file_or_directory_(1)?=
Date: Fri, 30 May 2025 11:47:47 +0000
Message-ID: <412294.c2922175516@nixpkgs.nixlore.dev>
In-Reply-To: <412294@nixpkgs.nixlore.dev>
References: <412294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412294#issuecomment-2922175516
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have it now. Will take a look at how to fix.

```❯ apx-gui
Running command: ['apx', 'subsystems', 'new', '--name', 'Subsystem1', '--stack', 'TestStack']

(.apx-gui-wrapped:7038): VTE-WARNING **: 12:46:29.306: (../src/vtepty.cc:667):bool _vte_pty_spawn_sync(VtePty*, const char*, const char* const*, const char* const*, GSpawnFlags, GSpawnChildSetupFunc, gpointer, GDestroyNotify, GPid*, int, GCancellable*, GError**): runtime check failed: ((spawn_flags & ignored_spawn_flags()) == 0)
Exception: g-io-error-quark: Failed to execute child process “apx”: Failed to execve: No such file or directory (1)
```
