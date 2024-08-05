From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox: discord tab crashes, but not in firefox-bin
Date: Mon, 05 Aug 2024 18:58:53 +0000
Message-ID: <332540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332540
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open discord in Firefox
2. Join a voice call, private message or server
3. Allow microphone access
4. Have somebody else join
5. UI does not react to clicks anymore, on hover effects are triggered however, no audio plays, after a while the tab crashes

### Expected behavior

Discord to work as normal, as it does in `firefox-bin`

### Screenshots
If applicable, add screenshots to help explain your problem.

![image](https://github.com/user-attachments/assets/2da4974a-c720-4480-8c06-1d3c4ffb4049)

### Additional context

Looked for duplicates with `is:issue discord label:"0.kind: bug" crash firefox is:open`

### Notify maintainers

@lovesegfault
@Hexadecimaaal
@taku0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332540
