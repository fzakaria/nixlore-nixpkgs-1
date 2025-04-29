From: "10leej" <10leej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: tokio-runtime-worker overflowed its stack
Date: Tue, 29 Apr 2025 22:22:18 +0000
Message-ID: <402923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402923
X-GitHub-Login: 10leej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Attekmpting to launch client via warp-taskbar I get spammed the lovely error of 
```
2025-04-29T22:15:49.632Z ERROR ThreadId(16) warp_taskbar::error_window: Terminating app, error "\"/usr/share/warp/images\" is not directory"
```

It seems the graphical client requires something in /usr and if it can;t find it then well. it crashes.



### Steps to reproduce

run command "warp-taskbar"

### Expected behaviour

I dunno I've honestly never used this app before, security team at work wants me to check it out

### Screenshots

![Image](https://github.com/user-attachments/assets/5b053614-a8b9-4094-8593-08240a4efe2f)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 24.11 (Vicuna), 24.11.717525.330d0a416792`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@devpikachu @marcusramberg 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402923
