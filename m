From: "ptrca" <ptrca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ida-free: the archive link is 404
Date: Sat, 24 May 2025 15:14:24 +0000
Message-ID: <410560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410560
X-GitHub-Login: ptrca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs/by-name/id/ida-free/package.nix#L30
Running wget on the url returns 404.


And the nix-env command stucks indefinitely:
```sh
➤ nix-env -iA nixpkgs.ida-free
installing 'ida-free-9.0sp1'
these 2 derivations will be built:
  /nix/store/wk3sqqxwwyww29iwvkx66hfg1lfbcwjx-ida-free-pc_90sp1_x64linux.run.drv
  /nix/store/82wlmwzk5s1ip9w89za572fd2m7vjx5j-ida-free-9.0sp1.drv
building '/nix/store/wk3sqqxwwyww29iwvkx66hfg1lfbcwjx-ida-free-pc_90sp1_x64linux.run.drv'...

trying https://archive.org/download/ida-free-pc_90sp1_x64linux/ida-free-pc_90sp1_x64linux.run
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
```

### Steps to reproduce

`nix-env -iA nixpkgs.ida-free`

### Expected behaviour

Install ida package successfully or report an error  if the url is dead.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/m3s9kr28wjhh52qkjrd9spnd4l6lprwf-nixpkgs/nixpkgs`

### Notify maintainers

@msanft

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
GitHub: https://github.com/NixOS/nixpkgs/issues/410560
