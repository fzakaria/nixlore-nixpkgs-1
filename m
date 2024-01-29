From: "bitfoo1" <bitfoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustdesk client not available on aarch64-darwin cause xdotool not on this platform
Date: Mon, 29 Jan 2024 10:47:09 +0000
Message-ID: <284743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284743
X-GitHub-Login: bitfoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As mentioned in the title. The rustdesk application seems not available on `aarch64-darwin` platform cause xdotool is not available.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add rustdesk to configuration.
2. Try to install 
3. Error:
```
error: Package ‘xdotool-3.20211022.1’ in /nix/store/kh5mw1hsalj27ha1wfvksljxyaikcmyb-source/pkgs/tools/X11/xdotool/default.nix:25 is not available on the requested hostPlatform:
```
### Expected behavior
Application is installable

### Additional context
Using this on Macboot Pro M1 Pro

### Notify maintainers

@ocfox 
@Leixb 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284743
