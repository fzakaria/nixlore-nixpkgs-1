From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycoin: 0.92.20230326 -> 0.92.20241201
Date: Thu, 05 Dec 2024 19:27:30 +0000
Message-ID: <361083.c2521226973@nixpkgs.nixlore.dev>
In-Reply-To: <361083@nixpkgs.nixlore.dev>
References: <361083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361083#issuecomment-2521226973
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [x] all depending packages build

Not applicable:

- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

Also tested with Bitcoin:

- [x] program `b58` properly converts a key to its hex representation
- [x] program `ku` converts a secret WIF to its public address and lists more useful information of the address
- [x] program `ku` generates key/address pairs
- [x] program `tx` downloads and dissects a given transaction

##### Comments

Thanks @r-ryantm !  Update looks good, I approve, should be merged.
