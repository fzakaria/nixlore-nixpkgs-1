From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4; python3Packages.py-libzfs: 22.12.4.2 -> 24.04.0
Date: Fri, 03 May 2024 12:30:23 +0000
Message-ID: <308642.c2092922985@nixpkgs.nixlore.dev>
In-Reply-To: <308642@nixpkgs.nixlore.dev>
References: <308642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308642#issuecomment-2092922985
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a `nixpkgs-review` run going, and `ceph` [fails to build] now:
```
/build/ceph-18.2.1/src/common/options/legacy_config_opts.h:5:10: fatal error: mgr_legacy_options.h: No such file or directory
    5 | #include "mgr_legacy_options.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```

Not sure how that's related, but it's marked as building correctly on hydra, and I can't see any relevant change to it since `nixos-unstable` (as of 63c3a29ca82437c87573e4c6919b09a24ea61b0f)

[fails to build]: https://gist.githubusercontent.com/nbraud/3e1ed8b9c43193f2a9956e30ace04209/raw/4db87f6449d26fc3d6eefc8f5eeed56685ab7e10/gistfile0.txt
