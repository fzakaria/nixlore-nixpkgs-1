From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Sat, 16 Nov 2024 09:04:18 +0000
Message-ID: <356385.c2480486661@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2480486661
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to [migrate](https://github.com/JohnRTitor/nixpkgs/commit/0b2aaecd825984f50ab1ef9d57584786b948d5fa) the cosmic packages like
> 
> https://github.com/NixOS/nixpkgs/blob/e2b0cccf5508f35c234ab79dc29c471e60825d7c/pkgs/by-name/co/cosmic-applets/package.nix#L28
> . But some of them failed, could you check @TomaSajt ?

Seems like importCargoLock also fetches git submodules, but my fetchCargoVendor does not. Will look into it.
