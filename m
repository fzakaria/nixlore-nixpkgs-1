From: "hensou" <hensou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onedriver: ERR Failed to start unit
Date: Mon, 26 Feb 2024 17:11:27 +0000
Message-ID: <291608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291608
X-GitHub-Login: hensou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing onedriver, and after specifying the directory, the program crashes when trying to add a new account.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install onedriver
2. Run onedriver-launcher
3. Try adding a new account
4. Specify the directory
5. Check the logs

### Expected behavior
It should not crash when adding a new account.

### Additional context

```console
➜  ~ onedriver-launcher
{"level":"warn","error":"open /home/user/.config/onedriver/config.yml: no such file or directory","path":"/home/user/.config/onedriver/config.yml","time":"2024-02-26T16:58:06Z","message":"Configuration file not found, using defaults."}
16:58:06 INF onedriver-launcher v0.14.1
16:58:13 INF Creating mountpoint. mountpoint=/home/user/onedrive_data systemdUnit=onedriver@home-user-onedrive_data.service
16:58:13 ERR Failed to start unit. error="Unit onedriver@home-user-onedrive_data.service not found."
```

### Notify maintainers

@massix 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05pre588267.73de017ef2d1`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.1`
- channels(root): `"home-manager, nixos, nixos-hardware"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291608
