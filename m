From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.ncurses5
Date: Fri, 03 May 2024 17:43:26 +0000
Message-ID: <308784.c2093484814@nixpkgs.nixlore.dev>
In-Reply-To: <308784@nixpkgs.nixlore.dev>
References: <308784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308784#issuecomment-2093484814
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix build ".#pkgsi686Linux.ncurses5^*"` builds for me and dev contains the files it should @ [d88e2d5](https://github.com/NixOS/nixpkgs/commit/d88e2d581fee6aa0daaea9551628684c5d5eb3cd) (current master)

Ok, thanks for letting me know :)

> Do `nix build nixpkgs#pkgsi686Linux.ncurses5 --rebuild`

 `error: some outputs of '/nix/store/qrblidcrxqb8mb1llys1rah4r33ipxmc-ncurses-abi5-compat-6.4.drv' are not valid, so checking is not possible`
