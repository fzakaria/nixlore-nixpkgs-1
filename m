From: "diagnostics0" <diagnostics0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ghostty: Error When Installing Through nix-env
Date: Thu, 10 Apr 2025 22:25:22 +0000
Message-ID: <397822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397822
X-GitHub-Login: diagnostics0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

On LMDE 6 with the multiuser install, Ghostty fails to install with `nix-env -iA nixpkgs.ghostty`.



### Steps to reproduce

1. With a multiuser install
2.  From  terminal run nix-env -iA nixpkgs.ghostty

### Expected behaviour

Ghostty should be installed correctly.

### Screenshots

![Image](https://github.com/user-attachments/assets/104a97a9-3104-410d-b547-6b187d3907c4)

### Relevant log output

```console
error: Unable to build profile. There is a conflict for the following files:

         /nix/store/ijbbn9d0j4jp00njldzwp7cq0lzbgw3r-ghostty-1.1.3-terminfo/share/terminfo/g/ghostty
         /nix/store/ijbbn9d0j4jp00njldzwp7cq0lzbgw3r-ghostty-1.1.3-terminfo/share/terminfo/g/ghostty
```

### Additional context

Another user from the forums who was helping me confirmed the package seems to be broken: https://discourse.nixos.org/t/error-when-installing-ghostty-via-nix-env/62855

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-32-amd64, LMDE, 6 (faye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/zf8yp25bn9lakdca0vad5kp98gij1mkl-nixpkgs/nixpkgs`


### Notify maintainers

@jcollie @pluiedev @getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397822
