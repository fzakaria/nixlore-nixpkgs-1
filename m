From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus: Creating new containers/vms blocked by apparmor
Date: Fri, 14 Feb 2025 09:17:08 +0000
Message-ID: <350012.c2658699430@nixpkgs.nixlore.dev>
In-Reply-To: <350012@nixpkgs.nixlore.dev>
References: <350012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350012#issuecomment-2658699430
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/lxc Maybe someone can take a look at this issue? I tried [some AppArmor profiles](https://discuss.linuxcontainers.org/t/creating-new-containers-vms-blocked-by-apparmor-on-nixos/21908/8?u=makisekurisu) but they do not apply to the gnutar launched by incusd.
