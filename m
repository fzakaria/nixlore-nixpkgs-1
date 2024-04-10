From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _64gram: 1.1.16 -> 1.1.17
Date: Wed, 10 Apr 2024 22:57:48 +0000
Message-ID: <303071.c2048567416@nixpkgs.nixlore.dev>
In-Reply-To: <303071@nixpkgs.nixlore.dev>
References: <303071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303071#issuecomment-2048567416
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... something weird happened there:

```
nixpkgs on  master [$] took 3m21s
❯ nix build .#_64gram
warning: Git tree '/home/guanranwang/Documents/Projects/git-repos/github.com/Guanran928/nixpkgs' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/m6af89394jz1ymrh5zrn8z9s59d67ffj-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-QWHC1NAAKpH9zU7cplCW2rNYckY87bpU7MEZ1ytSi58=
error: 1 dependencies of derivation '/nix/store/b069ghcbhwc4827kigvp0kgv9lad238s-64gram-1.1.17.drv' failed to build
```
