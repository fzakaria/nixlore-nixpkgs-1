From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vhba
Date: Wed, 22 Jan 2025 04:21:19 +0000
Message-ID: <375737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375737
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build vhba/cdemu on latest unstable
2. Get error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286311753

### Relevant log output

```console
error: builder for '/nix/store/90adn5bapgl362m9qagkpji0rxlimc4w-vhba-20240917.drv' failed with exit code 2;
       last 25 log lines:
       > mkdir: cannot create directory '.tmp_79': Permission denied
       > mkdir: cannot create directory '.tmp_82': Permission denied
       > mkdir: cannot create directory '.tmp_85': Permission denied
       > mkdir: cannot create directory '.tmp_88': Permission denied
       > mkdir: cannot create directory '.tmp_91': Permission denied
       > mkdir: cannot create directory '.tmp_94': Permission denied
       > mkdir: cannot create directory '.tmp_97': Permission denied
       > mkdir: cannot create directory '.tmp_100': Permission denied
       > mkdir: cannot create directory '.tmp_103': Permission denied
       > mkdir: cannot create directory '.tmp_106': Permission denied
       > mkdir: cannot create directory '.tmp_109': Permission denied
       > mkdir: cannot create directory '.tmp_112': Permission denied
       > mkdir: cannot create directory '.tmp_115': Permission denied
       > mkdir: cannot create directory '.tmp_118': Permission denied
       > mkdir: cannot create directory '.tmp_121': Permission denied
       > mkdir: cannot create directory '.tmp_124': Permission denied
       > mkdir: cannot create directory '.tmp_127': Permission denied
       > mkdir: cannot create directory '.tmp_130': Permission denied
       > mkdir: cannot create directory '.tmp_133': Permission denied
       > mkdir: cannot create directory '.tmp_136': Permission denied
       > mkdir: cannot create directory '.tmp_139': Permission denied
       > /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
       > make[1]: *** [/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/6b9j17qfxdvyh9kmi9fjgh6zg0ix8if5-linux-6.13-dev/lib/modules/6.13.0/build'
       > make: *** [Makefile:14: modules] Error 2
       For full logs, run 'nix log /nix/store/90adn5bapgl362m9qagkpji0rxlimc4w-vhba-20240917.drv'.
error: 1 dependencies of derivation '/nix/store/gl3zlvg1s6y57wyanw6arfc477bks8ib-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xnyq7a8cmkpy8h55nwgjnx20y9kjxvy-nixos-system-nixos-desktop-25.05.20250121.9e4d519.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250116.5df4362`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/l9nb64iii15y0nr37qrs1cfm6rlpg6gh-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375737
