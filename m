From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: init at 2.6.0
Date: Mon, 05 Feb 2024 17:43:30 +0000
Message-ID: <286446.c1927575687@nixpkgs.nixlore.dev>
In-Reply-To: <286446@nixpkgs.nixlore.dev>
References: <286446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286446#issuecomment-1927575687
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i thought new packges are now enforced to be added to `by-name` cc @infinisil

In this case, technically no new package is added, since the package wasn't being exposed (no `all-packages.nix` entry and not in `pkgs/by-name`) :smile: 

But yeah this would have to go into [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md).
