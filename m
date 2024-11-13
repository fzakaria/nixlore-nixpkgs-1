From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: picom
Date: Wed, 13 Nov 2024 11:17:23 +0000
Message-ID: <355643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355643
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build picom

### Build log
```
this derivation will be built:
  /nix/store/aq7y2pda7ds3l8a9yxvd2ib2iby7ywyd-source.drv
resolved derivation: '/nix/store/aq7y2pda7ds3l8a9yxvd2ib2iby7ywyd-source.drv' -> '/nix/store/s0v6l43nhpc1isshndcmc2jmslgsbkrb-source.drv'...
building '/nix/store/s0v6l43nhpc1isshndcmc2jmslgsbkrb-source.drv'...
exporting https://github.com/yshui/picom.git (rev v12.4) into /nix/store/rqzgi7a1dmqpnr3wz7hrl6ldxfqmlsn3-source
Initialized empty Git repository in /nix/store/rqzgi7a1dmqpnr3wz7hrl6ldxfqmlsn3-source/.git/
remote: Enumerating objects: 235, done.
remote: Counting objects: 100% (235/235), done.
remote: Compressing objects: 100% (204/204), done.
remote: Total 235 (delta 21), reused 118 (delta 18), pack-reused 0 (from 0)
Receiving objects: 100% (235/235), 703.02 KiB | 5.37 MiB/s, done.
Resolving deltas: 100% (21/21), done.
From https://github.com/yshui/picom
 * tag               v12.4      -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/s0v6l43nhpc1isshndcmc2jmslgsbkrb-source.drv':
         specified: sha256-5kScnKUHck86fsYrraeV2O2r6fsVFllRMp4GeNT627A=
            got:    sha256-qhuRDmKJLeeR13H4fBHYviKXdj89ZXCsfdou1JZJIh4=
error: build of '/nix/store/aq7y2pda7ds3l8a9yxvd2ib2iby7ywyd-source.drv' failed
```
### Additional context

Hash missmatch after 171c84558ebeb72aaf359108d630b19e8969c6ae by @reedrw

### Notify maintainers

@ertes @gepbird @twey @thiagokokada

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355643
