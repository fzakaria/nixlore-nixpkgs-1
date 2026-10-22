From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-diode: init at 1.19.2
Date: Thu, 22 Oct 2026 17:42:31 +0000
Message-ID: <374361.c6347287540@nixpkgs.nixlore.dev>
In-Reply-To: <374361@nixpkgs.nixlore.dev>
References: <374361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374361#issuecomment-6347287540
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All good, it was a good reminder this pr still exists :D

Hello fellow human! I just started getting into netbox, so you'll probably see me lurking around here more often :D !

> Not sure if `lib.packagesFromDirectoryRecursive` and especially the maintainers like it, but we can try if you'd like to.

Huh, not sure, but [another plugin you packaged](https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix#L29) with the same folder/pname difference seems to be doing fine and in this case it makes sense even more, since the pname is just plain ugly.

> Since you seam to be interested in the package: Would you like to be also added as a maintainer?

~~Sure, why not, I can drop it later :D ...not sure if I'll have the time, but I can try it.~~ It seems like he [main diode service ](https://github.com/netboxlabs/diode) is needed and I'm not sure if I am up to that at this point :/

> Also, can you test the plugin? I won't be able to for a couple of days and will probably forget it again...

I'll also be off until the end of this month, so I'm afraid I won't have the time... I haven't tested modules in a while so I have to think about it some more and find a nice way to streamline it, since I'll be probably testing more of these in the future.
