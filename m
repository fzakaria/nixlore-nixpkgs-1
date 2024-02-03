From: "T13nou" <T13nou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug on Floorp browser (no translation available, KDE theme break)
Date: Sat, 03 Feb 2024 09:18:56 +0000
Message-ID: <286009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286009
X-GitHub-Login: T13nou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi,

I'm currently running NixOS on stable channel 23.11 and have issues with Floorp browser.
1) The translation module doesn't work and only english is available
2) Transparency on taskbar disappears as soon as I launch Floorp

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Floorp
2. Launch Floorp
3. Transparency on taskbar disappears
4. Go to Settings > General > Language and change to "French" (Français)
5. No translation happens

### Expected behavior
All the UI should be translated in French and taskbar should stay transparent

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/64090484/df3ac864-d894-4570-937c-221386ffc57d)

### Additional context
N/A

### Notify maintainers

@christoph-heiss

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.2, NixOS, 23.11 (Tapir), 23.11.3640.56911ef3403a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/286009
