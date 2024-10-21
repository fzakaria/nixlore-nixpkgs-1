From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Orange Data Mining getting permission problem in Add-on installation
Date: Mon, 21 Oct 2024 01:59:20 +0000
Message-ID: <350125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350125
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Orange Data Mining or named as `python31xPackages.orange3` can't install add-on because permission issue & related things about add-on installation schema. I get this problem because I need to install Image Analytics add-on from add-on manager.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Orange Data Mining
2. Select Options -> Add-ons...
3. Get warning Orange can't get permissions to install add-on
4. Select yes and select Image Analytics
5. Get error report from Orange

### Expected behavior
This problems not happen & can install add-ons flawlessly

### Screenshots
![image](https://github.com/user-attachments/assets/83d74c63-68bc-49eb-9f1a-d8f2b868172f)
![image](https://github.com/user-attachments/assets/c2eb0c11-5e5c-40a4-a3a6-eeb86a56a79b)

### Additional context
I think it needs special Python environment for Orange & Orange can install add-on with it, based on [Orang Data Mining Download Instruction](https://orangedatamining.com/download/). And [this issue](https://github.com/NixOS/nixpkgs/issues/349903) solved after cleaning garbage and rebuild system again

### Notify maintainers
@mweinelt @lucasew

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[anifyuli@ThinkPad-X280:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350125
