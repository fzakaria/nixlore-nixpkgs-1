From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: Cannot find module './build/Debug/keymapping'
Date: Wed, 11 Jun 2025 20:14:14 +0000
Message-ID: <415946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415946
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

See log output

### Steps to reproduce

open cursor inside project directory in terminal using "cursor ."
look at the console

### Expected behaviour

no error messages

### Screenshots

_No response_

### Relevant log output

```console
Error: Cannot find module './build/Debug/keymapping'
Require stack:
- /nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1219:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:124485)
    at Module._load (node:internal/modules/cjs/loader:1050:27)
    at c._load (node:electron/js2c/node_init:2:16955)
    at Module.require (node:internal/modules/cjs/loader:1305:19)
    at require (node:internal/modules/helpers:182:18)
    at NativeBinding._init (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:19:24)
    at NativeBinding.getKeyMap (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:24:10)
    at exports.getKeyMap (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:63:18)
    at T2 (file:///nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/out/main.js:53:29887)
    at jh.g (file:///nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/out/main.js:53:30404) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js'
  ]
}
TypeError: Cannot read properties of null (reading 'getCurrentKeyboardLayout')
    at NativeBinding.getCurrentKeyboardLayout (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:34:29)
    at exports.getCurrentKeyboardLayout (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:60:18)
    at T2 (file:///nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/out/main.js:53:29903)
    at jh.g (file:///nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/out/main.js:53:30404)
TypeError: Cannot read properties of null (reading 'onDidChangeKeyboardLayout')
    at NativeBinding.onDidChangeKeyboardLayout (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:43:22)
    at exports.onDidChangeKeyboardLayout (/nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:66:18)
    at jh.g (file:///nix/store/3x686rb4njscymihnd9lfxrqnvjm0lw9-cursor-1.0.0-extracted/usr
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/qweered/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/qweered/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/qweered/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/qweered/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1gy9ax810zrn719m3r71564ckq39yc31-lix-2.93.0/share`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/415946
