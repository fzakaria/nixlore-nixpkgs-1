From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.48 -> 4.0.49
Date: Sat, 21 Jun 2025 11:16:19 +0000
Message-ID: <417436.r2947738696@nixpkgs.nixlore.dev>
In-Reply-To: <417436@nixpkgs.nixlore.dev>
References: <417436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417436#pullrequestreview-2947738696
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More, tested after cherry-picking the commit onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/08f22084e6085d19bcfb4be30d1ca76ecb96fe54):

- [x] tested `mcopy` to populate an efi boot filesystem for an iso image: works fine!

##### Possible improvements

Since [the review guidelines explicitly ask to verify the license](https://github.com/NixOS/nixpkgs/blob/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/pkgs/README.md?plain=1#L949): The license of the `mtools` package should actually be `gpl3Plus`.  [`gpl3` is deprecated](https://github.com/NixOS/nixpkgs/blob/08f22084e6085d19bcfb4be30d1ca76ecb96fe54/lib/licenses.nix#L1502), and the source code files permit "either version 3 of the License, or (at your option) any later version.".  As that change is unrelated to the version update, I do not consider it a blocker for this pull request; if done, it should happen in a separate commit.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
