From: "2giosangmitom" <2giosangmitom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave doesn't start after install Nvidia driver
Date: Mon, 09 Sep 2024 04:21:03 +0000
Message-ID: <340673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340673
X-GitHub-Login: 2giosangmitom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing the Nvidia driver, Brave browser fails to start. (Sway and Xfce)

### Expected behavior
Brave should start and run without issues.

### Screenshots

![brave](https://github.com/user-attachments/assets/da474ba7-0a0b-43ee-b774-3f51f19f4d72)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7-zen1, NixOS, 24.05 (Uakari), 24.05.20240907.68e7dce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.5`
 - nixpkgs: `/nix/store/32y945fdcfh1j5b8zv677vw7np9r7bbw-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340673
