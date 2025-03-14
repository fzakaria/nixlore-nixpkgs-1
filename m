From: "drishal" <drishal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kotatogram-desktop
Date: Fri, 14 Mar 2025 07:38:22 +0000
Message-ID: <389751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389751
X-GitHub-Login: drishal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

just add kotatogram-desktop to environment.systemPackages


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/yk7rrzz63mnh510d299cmdjl2zvmmlxv-tg_owt-0-unstable-2024-06-15.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/z1slkhnqx1lpma6jrnhfmp9pmgramniq-kotatogram-desktop-unwrapped-1.4.9-unstable-2024-09-27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dzvpsjb1vn8f6aqrz8d668xs7cyfy0f5-kotatogram-desktop-1.4.9-unstable-2024-09-27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8vdmn1s9065p8sd25c166hisznz8i1a2-kotatogram-desktop-1.4.9-unstable-2024-09-27_fish-completions.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-xwayland-24.1.6.drv-1/build"': Directory not empty
error: 1 dependencies of derivation '/nix/store/ymqb3s1lradm5na797hnalpw5imsi5f0-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/npsr8nsdc7rqcr4pfsrsg68xhzlrnidg-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fsfkn26ghgbyp43619wqgj1cyphs4y5a-nixos-system-nixos-desktop-25.05.20250313.6607cf7.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6-cachyos, NixOS, 25.05 (Warbler), 25.05.20250311.5f385ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/fkxcpljp08dcf58v6cbqb895kslb7r8x-source`
```

### Notify maintainers


---
@ilya-fedin 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/389751
