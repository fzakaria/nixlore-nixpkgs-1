From: "pvarga-dni" <pvarga-dni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nix-env_--upgrade_replaces_a_package_being_upgraded_with_a_diff?= =?utf-8?q?erent_one_instead_of_updating_it_(octave-8.3.0_=E2=86=92_octave?= =?utf-8?q?-8.3.0-zeromq-1.5.5)?=
Date: Thu, 16 Nov 2023 16:43:36 +0000
Message-ID: <267960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267960
X-GitHub-Login: pvarga-dni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
> nix-env --upgrade -b
upgrading 'octave-8.3.0' to 'octave-8.3.0-zeromq-1.5.5'
these 3 paths will be fetched (32.97 MiB download, 40.29 MiB unpacked):
  /nix/store/br8cg0kk0mhqpzkk6yizx45giq6clxv7-octave-8.3.0-zeromq-1.5.5
  /nix/store/ck7a7ali8g50fzs3zqckhln816fb80lw-libsodium-1.0.18
  /nix/store/diax9dzzgs3cfp8dqv2jzi7qdyrqlbnd-zeromq-4.3.4
copying path '/nix/store/ck7a7ali8g50fzs3zqckhln816fb80lw-libsodium-1.0.18' from 'https://cache.nixos.org'...
...
```

**Steps To Reproduce**

1. `nix-env --install -bA nixpkgs.octave`
2. `nix-env --upgrade -b`
3. `octave` → Error, it's no longer installed

**Expected behavior**

Installed packages being upgraded, or nothing if no updates are available.

**`nix-env --version` output**

`nix-env (Nix) 2.8.0`


**Priorities**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267960
