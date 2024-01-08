From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: disable strip phase
Date: Mon, 08 Jan 2024 23:05:33 +0000
Message-ID: <279685.c1881960214@nixpkgs.nixlore.dev>
In-Reply-To: <279685@nixpkgs.nixlore.dev>
References: <279685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279685#issuecomment-1881960214
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if this is for 486quake, note that i586 is hardcoded in the upstream djgpp (which I sed into 686 in the alternate version of this package)

https://github.com/NixOS/nixpkgs/blob/3384595b2101f7cc057bf2a7b832a6e39af455cd/pkgs/top-level/all-packages.nix#L609
