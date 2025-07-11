From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.astropy-helpers: cannot be installed
Date: Fri, 11 Jul 2025 11:07:06 +0000
Message-ID: <424288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424288
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`astropy-helpers-4.0.1`, which is a part of `nixpkgs`, cannot be installed through `nix-shell`

### Steps to reproduce

```bash
nix shell nixpkgs#python313Packages.astropy-helpers
```

Then errors are reported:
```
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … in the condition of the assert statement
         at /nix/store/qgycgcsahrjgyjxyb48izl0lm7r02b80-source/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: astropy-helpers-4.0.1 not supported for interpreter python3.13
```


### Expected behaviour

Should be installed normally

### Screenshots

_No response_

### Relevant log output

```console
The the section `steps to reproduce`
```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry './overlays-compat/' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.05 (Warbler), 25.05.20250708.88983d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/fw0ra797qv90xhr2033xbjlxv0520zaw-nixos-25.05/nixos`


```

### Notify maintainers


@smaret 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/424288
