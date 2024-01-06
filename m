From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Sat, 06 Jan 2024 04:38:54 +0000
Message-ID: <278162.c1879546382@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1879546382
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be inconvenient to read the configuration files from `$out/etc`, since they are read-only?
I think this package is for distros that use dpkg, such as Debian and Ubuntu, and makes no sense for NixOS.
IMO, it is fine without patching.
If necessary, you can write a module with home-manager or something and put the configuration in `/etc`.

What kind of usage do you expect, @mfresia?
