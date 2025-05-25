From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris: Cannot run winetricks: error loading libadwaita-1.so.0
Date: Sun, 25 May 2025 00:37:01 +0000
Message-ID: <410677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410677
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Cannot run winetricks.

### Steps to reproduce

Install `lutris`, add a game with wine runner, and then select "Winetricks" in the drop menu.

### Expected behaviour

Opens winetricks.

### Screenshots

_No response_

### Relevant log output

```console
lutris-wrapper: /home/ulysses/.local/share/lutris/runtime/winetricks/winetricks
Started initial process 2025667 from /home/ulysses/.local/share/lutris/runtime/winetricks/winetricks -q
Start monitoring process.
Executing cd /home/ulysses/.local/share/lutris/runtime/winetricks
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Using winetricks 20250102-next - sha256sum: d00f5634463f5ed00e3af93160e827cb99ab8c647fe7b31848fed806dac50eb5 with wine-8.0-3001-g39021e609a2 (Staging) and WINEARCH=win64
zenity: error while loading shared libraries: libadwaita-1.so.0: cannot open shared object file: No such file or directory
winetricks GUI enabled, using zenity 
zenity: error while loading shared libraries: libadwaita-1.so.0: cannot open shared object file: No such file or directory
Monitored process exited.
Initial process has exited (return code: 0)
All processes have quit
Exit with return code 0
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.90, NixOS, 24.11 (Vicuna), 24.11.717984.ba8b70ee098b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@Madouura @Steinhagen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410677
