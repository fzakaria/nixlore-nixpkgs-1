From: "kacperwyczawski" <kacperwyczawski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: localsend
Date: Mon, 25 Dec 2023 20:38:08 +0000
Message-ID: <276774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276774
X-GitHub-Login: kacperwyczawski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `localsend`

### Build log

```
error: builder for '/nix/store/72bjd7x50y8f95hsvjhnbphjk5xgcykd-localsend-1.12.0-dart-deps-list.json.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/xmirdp6khwp3caxkf1wg6pp5l2fj5rx0-source
       > source root is source/app
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Resolving dependencies...
       > ! permission_handler_windows 0.1.2 from git https://github.com/localsend/permission_handler_windows_noop.git at fc09b7 (overridden)
       > Got dependencies!
       > Running phase: buildPhase
       > The Flutter SDK is not available.
       For full logs, run 'nix log /nix/store/72bjd7x50y8f95hsvjhnbphjk5xgcykd-localsend-1.12.0-dart-deps-list.json.drv'.
error: 1 dependencies of derivation '/nix/store/vlmrbmpdh0siizgr5mh2pcmqs26dcs7x-localsend-1.12.0.drv' failed to build
```

### Additional context

[Localsend 1.12.0 release](https://github.com/localsend/localsend/releases/tag/v1.12.0)

### Notify maintainers

@sikmir 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 24.05 (Uakari), 24.05.20231219.54aac08`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276774
