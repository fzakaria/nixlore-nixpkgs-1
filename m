From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Thu, 07 Aug 2025 01:30:47 +0000
Message-ID: <400425.c3162125427@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-3162125427
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was experiencing the same with `environment.sessionVariables.NIXOS_OZONE_WL = "1";`
> 
> Also on Nvidia and with Cosmic DE
> 
> Have been using a custom `.desktop` entry with `--disable-gpu` as a workaround
> 
> Without `NIXOS_OZONE_WL=1` it launches without issue

Wait plexamp has a cli arg to disable the gpu? `plexamp --disable-gpu` doesn't do anything for me, I can still see it in nvtop as using my 7900xtx
