From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: am2rlauncher: Game crash upon attempt to start
Date: Thu, 18 Apr 2024 03:27:53 +0000
Message-ID: <304965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304965
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon trying to start AM2R in the launcher, instead the launcher just restarts.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy the ~/.config/AM2RLauncher folder from a good working launcher config (#304963)
2. Copy the ~/.local/share/AM2RLauncher folder from a good working launcher (#304963)
3. Try to start the game

### Expected behavior
The game launches.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/12480453/e21e5fdf-75ea-410d-9f4a-bba6bc0be468)

### Additional context
Here's the [AM2RLauncher.log](https://github.com/NixOS/nixpkgs/files/15019521/AM2RLauncher.log). Also nothing shows up in the console.
For the working configs, I used the flatpak version, and edited the paths in the various files to point to the correct path.


### Notify maintainers
@peeley 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
bash:nathaniel@main (130)
[~/.local/share/AM2RLauncher/Logs]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25-rt29, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304965
