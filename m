From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/service.sunshine: Sunshine service fails with "Failed at step EXEC spawning /bin/sleep: No such file or directory"
Date: Thu, 03 Apr 2025 12:42:54 +0000
Message-ID: <395748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395748
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Sunshine user service fails with error: Failed to start Self-hosted game stream host for Moonlight.

### Steps to reproduce

Enable sunshine module and rebuild.

```nix
 services.sunshine = {
       enable = true;
       autoStart = false;
       capSysAdmin = true;
       openFirewall = true;
     };
```

### Expected behaviour

Service starts normally.

### Screenshots

_No response_

### Relevant log output

```console
tra 03 14:39:32 nixos (sleep)[90803]: sunshine.service: Failed at step EXEC spawning /bin/sleep: No such file or directory
░░ Subject: Process /bin/sleep could not be executed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The process /bin/sleep could not be executed and failed.
░░ 
░░ The error number returned by this process is 2.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.8-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250331.77b584d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/w7ncjpwxd9hj1bjqi3wj0h1mp2d5pj86-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395748
