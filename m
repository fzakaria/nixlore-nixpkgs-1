From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkhunter: init at 1.4.6
Date: Fri, 12 Jul 2024 12:34:21 +0000
Message-ID: <289850.c2225485891@nixpkgs.nixlore.dev>
In-Reply-To: <289850@nixpkgs.nixlore.dev>
References: <289850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289850#issuecomment-2225485891
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It writes several config file in `$out/etc/rkhunter.conf`. This file should be intended to be edited by the user
> 
> In that case, continue to let it write to `$out`, but ensure that it still reads from `/etc` itself (not `/nix/store/.../etc/`). Then the end user can use `environment.etc` and configure it themselves.

How can we make it to read from `/etc` instead of `/nix/store/.../etc`)? And if so, what is the sense to still have `$out/etc`? Thanks for your answer btw
