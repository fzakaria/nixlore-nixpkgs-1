From: "mAbduqayum" <mAbduqayum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prisma: Can't remove prisma package
Date: Sun, 09 Mar 2025 08:57:11 +0000
Message-ID: <388392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388392
X-GitHub-Login: mAbduqayum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I wanted to try prisma for python. Mistakenly I have installed "prisma" (which is based on nodejs) instead of smth like "python310Packages.prisma". Then tried to remove it. The progress takes too long and the laptop hang...


### Steps to reproduce

- Install "prisma" from nixos packages.
- Then try remove it.
- Notice it uses full cpu power for more than hour (resulting in laptop freezing) without any results.


### Expected behaviour

It shouldn't take hours for nixos packages to be removed

### Screenshots

![Image](https://github.com/user-attachments/assets/59b4b5e3-9af2-40ab-94db-0bcdd4ff97ff)

### Relevant log output

```console
```

### Additional context

_No response_

### System metadata

➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250212.0ff09db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/9xr4v5kw14aqjg77nqfdspfm2fs2m786-source`

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/388392
