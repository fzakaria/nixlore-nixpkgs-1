From: "me00001" <me00001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Fri, 05 Jan 2024 23:01:39 +0000
Message-ID: <279029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279029
X-GitHub-Login: me00001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Be in nixos-unstable chanale
2. Run `nix-shell -p sage`

### Build log
```
       > error: command '/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin/gcc' failed with exit code 1
       > /nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 1553: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/27apx3wl13aylcch6b6hbh2a2nrcjlhd-python3.11-sagelib-10.0.drv'.
error: 1 dependencies of derivation '/nix/store/lq3fyrlmqc1zq1nv2idd4xjqwrkz2yip-python3-3.11.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3yhz8rl1013xqpvwm88a6niwlxdxcrbn-sage-with-env-10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i9a26mjd1c4qlrb69ci68w311zgrg1c8-sage-10.0.drv' failed to build

```
Full log https://gist.github.com/me00001/33be88056770dbc22d1deb98f7c89394
### Additional context

Add any other context about the problem here.

### Notify maintainers
@timokau
@omasanori
@7c6f434c
@collares

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[suliman@nixos:~/git/lab]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05pre565234.bd645e8668ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(suliman): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279029
