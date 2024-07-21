From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: 4.15 -> {4.16,4.17,4.18,4.19}
Date: Sun, 21 Jul 2024 21:52:07 +0000
Message-ID: <324693.c2241785238@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2241785238
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Out of respect to other users who need a bleeding-edge Xen, I will not be postponing major updates to the main package, as these pinned versions are available. -- @SigmaSquadron ([#324693 (comment)](https://github.com/NixOS/nixpkgs/pull/324693#issuecomment-2241781530))
> 
> Those are on the unstable branch, stable is meant to lag behind

I assume 24.11 will get 4.19. Once 4.20 releases, 4.18 and 4.19 will continue to receive security updates through the backports system, but 24.11 (stable) will not get 4.20.
If you're on stable, then you can leave `pkgs.xen` in your config, as it will only update to a breaking version at the next NixOS release. (and I will include release notes when that happens)
