From: "laishulu" <laishulu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlykey: fails to launch on x86_64 linux
Date: Mon, 03 Mar 2025 15:22:47 +0000
Message-ID: <386751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386751
X-GitHub-Login: laishulu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The app open a blank GUI, can't function well.



### Steps to reproduce

- open terminal
- type: onlykey

Then the GUI pops up, but with no content.

### Expected behaviour

the GUI functions well, no error in log.

### Screenshots

![Image](https://github.com/user-attachments/assets/5fc4e2ce-06db-412d-9a74-8d6d91c7aa45)

### Relevant log output

```console
[0303/230852.574138:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0303/230852.574412:ERROR:process_memory_range.cc(75)] read out of range
[0303/230852.574438:ERROR:process_memory_range.cc(75)] read out of range
[5131:5131:0303/230852.651742:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
[5170:5170:0303/230852.812504:ERROR:viz_main_impl.cc(166)] Exiting GPU process due to errors during initialization
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.79, NixOS, 24.11 (Vicuna), 24.11.714772.11415c7ae853`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/386751
