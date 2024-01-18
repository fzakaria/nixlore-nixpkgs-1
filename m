From: "tjmcwiz" <tjmcwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inSync produces bwrap: Can't chdir to /etc/nixos: No such file or directory
Date: Thu, 18 Jan 2024 14:56:24 +0000
Message-ID: <281798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281798
X-GitHub-Login: tjmcwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
inSync doesn't appear to work --- upon executing the command insync returns the message
bwrap: Can't chdir to /etc/nixos: No such file or directory

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install insync via configuration.nix within the environment.systemPackages section 
2. type in the command insync on  Konsole (with whatever parameters)
3. returns "bwrap: Can't chdir to /etc/nixos: No such file or directory"

### Expected behavior
insync to be reachable and produce error free output 

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
which insync returns /run/current-system/sw/bin/insync

The directory /etc/nixos does exist 

Caveat: I am new to NixOS so I could have made a newbie mistake ..... I reviewed the open issues so I understand there are some issues with inSync currently but this problem seems different since it looks like the 'install' had issues so that the command doesn't work at all.

### Notify maintainers
@hellwolf 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2962.b8dd8be3c790`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.2962.b8dd8be3c790`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281798
