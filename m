From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails for multiple packages
Date: Mon, 27 Nov 2023 08:26:03 +0000
Message-ID: <270374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270374
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to build a configuration that has woked just fine. I first experienced the problems yesterday. The problems occur on the unstable channel. Reverting to 23-11 did show the same behaviour. (last working build was when unstable was at 23.11) I am still learning NixOS but it seems like the problems correlate with some cmake issues. E.g. the [log.txt](https://github.com/NixOS/nixpkgs/files/13471504/log.txt) shows mutliple dependencies missing.
It also seems to have an effect on the build of multiple packages. I have seen crashes in trying to build Nvidia drivers, as well as Vivaldi browse and some more so I don't think the bug is related to a particular package.

If there is any additional information that I can provide to help. I would also like to update the title to something more meaningful but everything is a shot into the blue for me at this point.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Configuration can be found [here](https://gitlab.com/relief-melone/nixos-config)
2. use nixos-unstable as nix channel
3. `sudo nixos-rebuild test` or switch
4. Build errors with failing to build dependencies of derivations for multiple pckages

### Expected behavior
The build should run through without errors


### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11pre550515.e4ad989506ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270374
