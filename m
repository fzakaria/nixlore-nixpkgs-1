From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `prismlauncher`: segfault on launch
Date: Fri, 18 Apr 2025 17:16:00 +0000
Message-ID: <399800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399800
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Whenever Prism is launcher is launched on Nixpkgs unstable (Prism v9.4) it crashes with a segfault. I presume this is something to do with hardware in my setup, but I am not sure entirely what.

### Steps to reproduce

(for me)

- Install `prismlauncher` from unstable
- Run `prismlauncher` from a terminal
- Observe the segfault

### Expected behaviour

No sefgault

### Screenshots

_No response_

### Relevant log output

```console
`zsh: segmentation fault (core dumped)  prismlauncher`
```

### Additional context

Hardware:
**GPU:** AMD Radeon RX 6650 XT
**CPU:** AMD Ryzen 5 7600

If I roll back to Nixpkgs stable (Prism v9.2) then the issue is resolved

When prism is launched, the UI never displays

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

### Notify maintainers

@Minion3665 
@Scrumplex 
@getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399800
