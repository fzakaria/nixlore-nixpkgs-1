From: "saygo-png" <saygo-png@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sanoid: fails to launch when `services.sanoid.enable = true`
Date: Fri, 04 Jul 2025 02:05:33 +0000
Message-ID: <422256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422256
X-GitHub-Login: saygo-png
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running sanoid throws error if `services.sanoid.enable = true`.

### Steps to reproduce
- Set `services.sanoid.enable` to `true`.
- Run `nix-shell -p sanoid --run sanoid`.

### Expected behaviour

Program runs without failure regardless of option.

### Relevant log output

```console
>sanoid
mkdir /var/cache/sanoid: File exists at /nix/store/qgd8lnga4g19g7brd3kgchd14i0fiyrw-sanoid-2.3.0/bin/.sanoid-wrapped line 53.
>sanoid --configdir /nix/store/7hz25phkpd5plcbw8sk1xx83dxk6fa0q-sanoid.conf
mkdir /var/cache/sanoid: File exists at /nix/store/qgd8lnga4g19g7brd3kgchd14i0fiyrw-sanoid-2.3.0/bin/.sanoid-wrapped line 53.
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

### Notify maintainers

@lopsided98 @Frostman 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422256
