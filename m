From: "jmastr" <jmastr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Tue, 02 Apr 2024 16:06:43 +0000
Message-ID: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994
X-GitHub-Login: jmastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pulumi-bin v3.112.0 from unstable (https://github.com/NixOS/nixpkgs/commit/f3842e03210a02a90495b886a2655c1af3f92d9b)

### Build log

```
unpacking channels...
building Nix...
building the system configuration...
these 10 derivations will be built:
  /nix/store/9cry4zbp8bdcs9d760h5xwaysn7ll04z-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz.drv
  /nix/store/ncy6ilnjiczrpkgk7dzhgimdmirxza2g-pulumi-3.112.0.drv
  /nix/store/ycknakgqa66d2w6p9zy42chrdf297kh2-home-manager-path.drv
  /nix/store/5l0kd0ka9vkbyq7c4fsdwcxs3zb1imvm-activation-script.drv
  /nix/store/mcj5k69mhh4pgkfhva9y6x57gb92svli-home-manager-generation.drv
  /nix/store/q5winh1vzm9pkcx30x51mw7kifq0l9rr-unit-home-manager-julian.service.drv
  /nix/store/mq68ijc4nipjnmdnhrbw54nprhhc4chg-system-units.drv
  /nix/store/mqw9047aswb4h6y36806d8nv4hhvych7-etc-current-packages.drv
  /nix/store/c373qsdwpbnjpwwii9j4hxxjlrg2hf67-etc.drv
  /nix/store/cn4x3hifiml2my0x6fsvsc47pwif23nf-nixos-system-nixos-23.11.5742.219951b495fc.drv
building '/nix/store/mqw9047aswb4h6y36806d8nv4hhvych7-etc-current-packages.drv'...
building '/nix/store/9cry4zbp8bdcs9d760h5xwaysn7ll04z-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz.drv'...

trying https://api.pulumi.com/releases/plugins/pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121  100   121    0     0    508      0 --:--:-- --:--:-- --:--:--   508
100  216M  100  216M    0     0  10.7M      0  0:00:20  0:00:20 --:--:-- 11.6M
error: hash mismatch in fixed-output derivation '/nix/store/9cry4zbp8bdcs9d760h5xwaysn7ll04z-pulumi-resource-aws-v6.28.1-linux-amd64.tar.gz.drv':
         specified: sha256-pxfmEmc1cbvIygamFiVyEp7mCXyBnqpyydErXVXMKK0=
            got:    sha256-YcvSerK0X3YDLP/IiiKmG3jJ7H4exWV1pZ2cLp9GVfs=
error: 1 dependencies of derivation '/nix/store/ncy6ilnjiczrpkgk7dzhgimdmirxza2g-pulumi-3.112.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ycknakgqa66d2w6p9zy42chrdf297kh2-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mcj5k69mhh4pgkfhva9y6x57gb92svli-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q5winh1vzm9pkcx30x51mw7kifq0l9rr-unit-home-manager-julian.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mq68ijc4nipjnmdnhrbw54nprhhc4chg-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c373qsdwpbnjpwwii9j4hxxjlrg2hf67-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cn4x3hifiml2my0x6fsvsc47pwif23nf-nixos-system-nixos-23.11.5742.219951b495fc.drv' failed to build
```

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(julian): `""`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-jmastr, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300994
