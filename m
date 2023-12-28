From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud28: Forms page is blank
Date: Thu, 28 Dec 2023 00:08:51 +0000
Message-ID: <277206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277206
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The extraApp called ``forms`` displays as blank.
This was working fine on nextcloud27.
Rest of the site is working fine.

### Steps To Reproduce
Steps to reproduce the behavior:

1. I am currently on ``'github:NixOS/nixpkgs/5f64a12a728902226210bf01d25ec6cbb9d9265b' (2023-12-24)``
2. Have ``forms`` in ``extraApps``
3. Go to webpage
4. It is blank on:
   * Firefox
   * Chrome
   * Edge

### Expected behavior
It should display the normal forms page.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/7858375/c42024e4-cec2-4945-99fd-34eec4f5e1f0)

### Additional context
Found non-nixos issue relating to it here:

* https://github.com/nextcloud/forms/issues/1838
* https://github.com/linuxserver/docker-nextcloud/issues/388

Seems it may be a ``content-type`` related issue?

### Notify maintainers
@schneefux @bachp @globin @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.11-6-pve, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277206
