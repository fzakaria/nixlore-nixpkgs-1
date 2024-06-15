From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `turtle` pkg's nautilus integration does not work on NixOS inside a nix-shell
Date: Sat, 15 Jun 2024 05:33:34 +0000
Message-ID: <319958.c2169139480@nixpkgs.nixlore.dev>
In-Reply-To: <319958@nixpkgs.nixlore.dev>
References: <319958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319958#issuecomment-2169139480
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried adding `turtle`, `gnome.nautilus-python` and `gnome.nautilus` to the same output path (e.g. `environment.systemPackages`, `users.users.<someone>.packages`, `home.packages`, or using `symlinkJoin`)?

------

My preferred ID is aleksana, but you see, someone already took it. If you want to solve the problem please negotiate with them 😅

And the maintainer's name does not necessarily equal to the GitHub ID, and if you want to find their GitHub id, you can search the package on https://search.nixos.org and click relevant maintainer link.
