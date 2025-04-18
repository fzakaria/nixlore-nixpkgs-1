From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddccontrol: gddccontrol doesn't work
Date: Fri, 18 Apr 2025 19:49:35 +0000
Message-ID: <399835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399835
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

In ddccontrol service:
```
.I/O warning : failed to load "/nix/store/pdvg5jr2ahs3ids4p4rs0280mny7h3s8-ddccontrol-db-20240920/share/ddccontrol-db/monitor/DIGFFFF.xml": No such file or directory
Document not parsed successfully.
I/O warning : failed to load "/nix/store/pdvg5jr2ahs3ids4p4rs0280mny7h3s8-ddccontrol-db-20240920/share/ddccontrol-db/monitor/DIGlcd.xml": No such file or directory
Document not parsed successfully.
```

If try run gddccontrol:
```
I/O warning : failed to load "/nix/store/pdvg5jr2ahs3ids4p4rs0280mny7h3s8-ddccontrol-db-20240920/share/ddccontrol-db/monitor/DIGFFFF.xml": No such file or directory
Document not parsed successfully.
I/O warning : failed to load "/nix/store/pdvg5jr2ahs3ids4p4rs0280mny7h3s8-ddccontrol-db-20240920/share/ddccontrol-db/monitor/DIGlcd.xml": No such file or directory
Document not parsed successfully.
Segmentation fault (core dumped)
```

### Steps to reproduce

Add config option `services.ddccontrol.enable = true`

### Expected behaviour

It expected that programm will correctly look for files in the ddccontrol-db.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/399835
