From: "leonardrua" <leonardrua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?apx-gui:_Failed_to_execute_child_process_=E2=80=9Capx=E2=80=9D:?= =?utf-8?q?_Failed_to_execve:_No_such_file_or_directory_(1)?=
Date: Fri, 30 May 2025 09:51:29 +0000
Message-ID: <412294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412294
X-GitHub-Login: leonardrua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I cannot create a subsystem inside of the gui even though `apx` is installed.

### Steps to reproduce

1. Click on "New Subsystem"
2. See error

### Expected behaviour

The subsystem created successfully.

### Screenshots

![Image](https://github.com/user-attachments/assets/8b8de55b-ee05-47ec-96e4-4ceb81f0e131)

### Relevant log output
```console
MESA-INTEL: warning: Haswell Vulkan support is incomplete
MESA-INTEL: warning: ../src/intel/vulkan_hasvk/anv_formats.c:752: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan_hasvk/anv_formats.c:783: FINISHME: support more multi-planar formats with DRM modifiers
HTTPConnectionPool(host='localhost', port=80): Max retries exceeded with url: /events?since=2025-05-30T09:49:47&stream=false (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7eb30daa1b20>: Failed to establish a new connection: [Errno 111] Connection refused'))
No new events queue.  Skipping UI refresh...
HTTPConnectionPool(host='localhost', port=80): Max retries exceeded with url: /events?since=2025-05-30T09:49:47&stream=false (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7eb30daa20f0>: Failed to establish a new connection: [Errno 111] Connection refused'))
No new events queue.  Skipping UI refresh...
HTTPConnectionPool(host='localhost', port=80): Max retries exceeded with url: /events?since=2025-05-30T09:49:47&stream=false (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7eb30daa3230>: Failed to establish a new connection: [Errno 111] Connection refused'))
No new events queue.  Skipping UI refresh...
HTTPConnectionPool(host='localhost', port=80): Max retries exceeded with url: /events?since=2025-05-30T09:49:47&stream=false (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7eb30dabbc80>: Failed to establish a new connection: [Errno 111] Connection refused'))
No new events queue.  Skipping UI refresh...
Running command: ['apx', 'subsystems', 'new', '--name', 'vso-pico', '--stack', 'vso-pico']

(.apx-gui-wrapped:5597): VTE-WARNING **: 17:49:54.359: (../src/vtepty.cc:667):bool _vte_pty_spawn_sync(VtePty*, const char*, const char* const*, const char* const*, GSpawnFlags, GSpawnChildSetupFunc, gpointer, GDestroyNotify, GPid*, int, GCancellable*, GError**): runtime check failed: ((spawn_flags & ignored_spawn_flags()) == 0)
Exception: g-io-error-quark: Gagal menjalankan proses anak “apx”: Failed to execve: No such file or directory (1)
HTTPConnectionPool(host='localhost', port=80): Max retries exceeded with url: /events?since=2025-05-30T09:49:47&stream=false (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7eb30dab94c0>: Failed to establish a new connection: [Errno 111] Connection refused'))
No new events queue.  Skipping UI refresh...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-lqx1, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`

### Notify maintainers

@chewblacka

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412294
