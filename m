From: "orhnk" <orhnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patching RustRover JetBrains IDE
Date: Sat, 02 Dec 2023 08:31:21 +0000
Message-ID: <271612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271612
X-GitHub-Login: orhnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
as JetBrains requires some patches as described in [NixOS wiki](https://nixos.wiki/wiki/Jetbrains_Tools)
but applying these patches (as following) doesn't have an effect to RustRover.

[Gist to my config](https://gist.github.com/utfeight/60c1f1794b46b5732e2660646fca2cae)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install RustRover
2. Patch it according to my config
3. Initializing RustRover gives errors.

### Expected behavior
clean init process

### Screenshots

https://github.com/NixOS/nixpkgs/assets/101834410/77b01356-2a46-4d78-9c0f-b53a9c5d4413

### Additional context
I'm using clion as well. I have applied the same configuration to CLion which works almost smoothly (which-key plugin gives pukes some errors but It doesn't have a patch on nixpkgs)

### Notify maintainers
@Followin @wegank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271612
