From: "Magicloud" <Magicloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker_25 cannot be started with ZFS.
Date: Fri, 05 Apr 2024 15:23:31 +0000
Message-ID: <301242.c2040080785@nixpkgs.nixlore.dev>
In-Reply-To: <301242@nixpkgs.nixlore.dev>
References: <301242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301242#issuecomment-2040080785
X-GitHub-Login: Magicloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this does not work in unstable channel, either. I wiped all docker packages in nix store and tried with unstable. No luck.

One thing I noticed is that, with docker_24 in 23.11 channel, there is a Go building process during `nixos-rebuild build`. But with unstable channel, it seems directly copied from cache.nixos.org.
