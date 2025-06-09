From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpodder: ModuleNotFoundError: No module named 'imp'
Date: Mon, 09 Jun 2025 15:27:07 +0000
Message-ID: <415340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415340
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when starting gpodder from the command-line, gpodder fails with an import error:

> ModuleNotFoundError: No module named 'imp'

### Steps to reproduce

invoke gpodder

### Expected behaviour

gpodder should start, without import error

### Screenshots

_No response_

### Relevant log output
```console
$ gpodder
Storing data in /home /rdlp/.config/gPodder (GPODDER_HOME is set)
Storing downloads in /home /rdlp/podcasts (GPODDER_DOWNLOAD_DIR is set)
1749482359.278136 [gpodder.log] ERROR: Uncaught exception: Traceback (most recent call last):
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/bin/..gpodder-wrapped-wrapped", line 182, in <module>
    main()
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/bin/..gpodder-wrapped-wrapped", line 174, in main
    from gpodder.gtkui import app
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/lib/python3.12/site-packages/gpodder/gtkui/app.py", line 31, in <module>
    from gpodder import core, util
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/lib/python3.12/site-packages/gpodder/core.py", line 25, in <module>
    from gpodder import config, dbsqlite, extensions, model, util
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/lib/python3.12/site-packages/gpodder/extensions.py", line 34, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'

Traceback (most recent call last):
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/bin/..gpodder-wrapped-wrapped", line 182, in <module>
    main()
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/bin/..gpodder-wrapped-wrapped", line 174, in main
    from gpodder.gtkui import app
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/lib/python3.12/site-packages/gpodder/gtkui/app.py", line 31, in <module>
    from gpodder import core, util
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/lib/python3.12/site-packages/gpodder/core.py", line 25, in <module>
    from gpodder import config, dbsqlite, extensions, model, util
  File "/nix/store/jpapzmkyvvjpd5kz517hjpi0cd7xm05v-gpodder-3.11.4/lib/python3.12/site-packages/gpodder/extensions.py", line 34, in <module>
    import imp
ModuleNotFoundError: No module named 'imp'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11pre811950.3e3afe5174c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - channels(oo): `"nixpkgs"`
 - nixpkgs: `/nix/store/caqplyxqp6w9dsv2vd4vhlk7acb1n65y-nixpkgs/nixpkgs`

### Notify maintainers

@Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/415340
