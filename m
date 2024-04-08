From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: 2.19.3 -> 2.19.4
Date: Mon, 08 Apr 2024 11:38:58 +0000
Message-ID: <302530.c2042524738@nixpkgs.nixlore.dev>
In-Reply-To: <302530@nixpkgs.nixlore.dev>
References: <302530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302530#issuecomment-2042524738
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building monotone fails with:

```
…
monotone> REAL_BLDDIR=/private/tmp/nix-build-monotone-1.1-unstable-2021-05-01.drv-0/source; \
monotone> (cd . && $REAL_BLDDIR/mtn manpage --norc) 2>/dev/null >mtn.1 || rm -f mtn.1
monotone> /nix/store/crs76r1gifq0ay48v4kvws42fc59gmx5-bash-5.2p26/bin/bash: line 2: 18779 Abort trap: 6           ( cd . && $REAL_BLDDIR/mtn manpage --norc ) 2> /dev/null > mtn.1
monotone>  /nix/store/x07qawlqzqac7mz7cq0k8q9fks6bkpgc-coreutils-9.4/bin/mkdir -p '/nix/store/gn16vxq006mbgbh3n9pj7w1ln8w3a8nv-monotone-1.1-unstable-2021-05-01/share/man/man1'
monotone>  /nix/store/x07qawlqzqac7mz7cq0k8q9fks6bkpgc-coreutils-9.4/bin/install -c -m 644 src/util/mtnopt.1 extra/bin/mtn-cleanup.1 ./mtn.1 '/nix/store/gn16vxq006mbgbh3n9pj7w1ln8w3a8nv-monotone-1.1-unstable-2021-05-01/share/man/man1'
monotone> install: cannot stat './mtn.1': No such file or directory
```

I'll look into it in the coming days
