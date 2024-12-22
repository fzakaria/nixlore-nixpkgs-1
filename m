From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conjure-tor: init at 0-unstable-2024-11-11
Date: Sun, 22 Dec 2024 18:14:30 +0000
Message-ID: <367417.c2558543993@nixpkgs.nixlore.dev>
In-Reply-To: <367417@nixpkgs.nixlore.dev>
References: <367417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367417#issuecomment-2558543993
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How about [`updateScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)? (it is applied automatically to all python packages, but not go)
> 
> What should I set it to? Is `passthru.updateScript = nix-update-script { };` enough?

Yes
