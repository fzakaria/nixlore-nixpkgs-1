From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualboxKvm: broken since virtualbox update (patch not found)
Date: Sun, 02 Feb 2025 17:57:06 +0000
Message-ID: <378891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378891
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Since virtualbox was upgraded to 7.1.6 in https://github.com/NixOS/nixpkgs/pull/378195/files  the virtualboxKvm package cannot be biuld anymore


### Steps to reproduce

Try to build virtualboxKvm from latest nixos-24.11 channel.

### Expected behaviour

The package should build.

### Screenshots

_No response_

### Relevant log output

```console
       > trying https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20241220/kvm-backend-7.1.6-dev-20241220.patch
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download virtualbox-7.1.6-kvm-dev-20241220.patch from any mirror
       For full logs, run 'nix log /nix/store/2hrrqsj4wb8h5b4jzq14c3pzzx8qil19-virtualbox-7.1.6-kvm-dev-20241220.patch.drv'.
```

Note, the patch for that version only exists for version 7.1.4.

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20250122.47addd7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-21.11.336182.a25df4c2b79"`
 - nixpkgs: `/etc/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378891
