From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: httpie-desktop: cannot log in github account (cannot handle pie:// url)
Date: Sat, 21 Sep 2024 20:49:41 +0000
Message-ID: <343578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343578
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

HTTPie desktop cannot log in GitHub account because it does not handle pie:// url. Running `xdg-open pie://test` gets
```console
gio: pie://test: The specified location is not supported
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and launch httpie-desktop
2. Log in GitHub account. A webpage will be open.
3. After authorizing, the browser sends a request to pie://auth. Nothing happens then after selecting using xdg-open to open it.

### Expected behavior
Logs in GitHub account.

### Additional context
Browser is Brave.

### Notify maintainers

@luftmensch-luftmensch

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.111, NixOS, 24.05 (Uakari), 24.05.5197.944b2aea7f0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343578
