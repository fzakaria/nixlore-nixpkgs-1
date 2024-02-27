From: "etrigan63" <etrigan63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lensfun applications are missing
Date: Tue, 27 Feb 2024 15:21:37 +0000
Message-ID: <291860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291860
X-GitHub-Login: etrigan63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed the lensfun package from nixpkgs. None of the documented lensfun commands are present.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install lensfun
2. Run lensfun-update-data
3. Command not found

### Expected behavior
I should be able to install lensfun, run lensfun-update-data and get the latest lensfun database installed in ~/.local/share/lensfun

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/7347264/d40e4975-fe10-4557-9cae-54200fbbb441)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@flokli

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 23.11 (Tapir), 23.11.4761.5bf1cadb72ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291860
