From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switcheroo: Error While Processing: "cannot generate command"
Date: Sat, 27 Jul 2024 11:36:58 +0000
Message-ID: <330390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330390
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Switcheroo fails with the error in the title. This does not happen in the Flatpak version (tested).

### Steps To Reproduce
(the formats might not matter, but I've specified them just in case)
Steps to reproduce the behavior:
1. Open a PNG file in Switcheroo
2. Convert to a JPEG file.
3. Select the output filename.
4. Error should happen.

### Expected behavior
The image should convert without any errors.

### Screenshots
![A screenshot of the error message in the title](https://github.com/user-attachments/assets/bd768a6d-9129-4b89-846f-69a5e83bb16f)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@michaelgrahamevans

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11pre657537.5ad6a14c6bf0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330390
