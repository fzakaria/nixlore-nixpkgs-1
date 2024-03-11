From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spell checking broken in Tuba 0.6.3
Date: Mon, 11 Mar 2024 15:56:50 +0000
Message-ID: <295026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295026
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Spell checking in the nixpkgs version of Tuba appears to be broken whereas it works in the flatpak. In the nixpkgs version of Tuba the only language listed in the right click menu of the composer it Hebrew. I suspect this is relevant.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Tuba
2. Compose a message with a typo
3. No spellcheck

### Expected behavior
Spellcheck should be working like the flatpak version.

### Screenshots
Languages right click menu in nixpkgs Tuba
![Screenshot from 2024-03-11 11-45-20](https://github.com/NixOS/nixpkgs/assets/126119280/d73642cc-266d-4d76-8b3e-46effa57db31)

Same menu in flatpak Tuba
![Screenshot from 2024-03-11 11-43-51](https://github.com/NixOS/nixpkgs/assets/126119280/2e4da6ec-512b-4bc4-abd0-96fc0d977183)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@chuangzhu @Aleksanaa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.81, NixOS, 23.11 (Tapir), 23.11.20240308.2be119a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(sasha): `"nixos, nixpkgs"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/home/sasha/.nix-defexpr/channels/nixpkgs`
```
My full nixos config can be found here: https://git.sr.ht/~zethra/nixcfg

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295026
