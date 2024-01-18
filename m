From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.firefox.nativeMessagingHosts not working
Date: Thu, 18 Jan 2024 07:42:36 +0000
Message-ID: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

programs.firefox.nativeMessagingHosts is not working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set

```
programs.firefox.nativeMessagingHosts.packages = [ pkgs.plasma-browser-integration ];
programs.firefox.nativeMessagingHosts.browserpass = true;
```

2. Start firefox
3. Try the integrations, none is working

### Expected behavior

Addons find their native messaging host.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/427866/5d0f5b10-3d2d-4cb6-aa55-05cbde45351f)

### Notify maintainers

@danth (firefox maintainer)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.git.428544ae95ee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/var/src/nixpkgs`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281710
