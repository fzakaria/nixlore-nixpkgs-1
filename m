From: "techyporcupine" <techyporcupine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HomeAssistant: Setup failed for 'smartthings'
Date: Thu, 11 Apr 2024 23:07:56 +0000
Message-ID: <303483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303483
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently, after updating my HA instance that is running on NixOS, I get `Setup failed for 'smartthings': Unable to import component: No module named 'pkg_resources'` when I start HA and I cannot use the SmartThings integration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable HA on NixOS
2. Have SmartThings set up
3. Update to whatever version caused it (I haven't been able to determine what version it was that broke)

### Expected behavior
I expect the SmartThings integration to successfully run and connect to the devices it should and be usable, instead I get an entirely non-functional integration.

### Additional context
I do not think this is an HA wide issue after doing some Google searching with the issue, I think it is NixOS related, but someone can correct me if I'm wrong.

### Notify maintainers
Can't tell exactly who to ping here, but I think at least @mweinelt 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4, NixOS, 24.05 (Uakari), 24.05.20240406.ff0dbd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/j10523yhkcc34478azkgcl70yzcx6j2j-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303483
