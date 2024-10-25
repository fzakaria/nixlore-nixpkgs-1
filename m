From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.5.6 -> 4.5.8
Date: Fri, 25 Oct 2024 10:17:58 +0000
Message-ID: <350974.c2437417797@nixpkgs.nixlore.dev>
In-Reply-To: <350974@nixpkgs.nixlore.dev>
References: <350974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350974#issuecomment-2437417797
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/2768c7d042a37de65bb1b5b3268fc987e534c49d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [x] all depending packages build
- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

##### Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- electrum
- electrum.dist

##### Comments

Tested after cherry-picking onto [recent nixos-unstable](https://github.com/NixOS/nixpkgs/tree/2768c7d042a37de65bb1b5b3268fc987e534c49d): Program starts and looks familiar, lists known addresses and their transactions.  I approve!  (I did not try to create/submit a transaction.)
