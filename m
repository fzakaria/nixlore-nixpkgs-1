From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-calculator: add itself to wrapper path
Date: Sun, 26 Nov 2023 22:32:38 +0000
Message-ID: <269258.c1826916558@nixpkgs.nixlore.dev>
In-Reply-To: <269258@nixpkgs.nixlore.dev>
References: <269258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269258#issuecomment-1826916558
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, it is weird that the search provider would be in `XDG_DATA_DIRS` but not the program itself on `PATH`. What shell do you use, do you perhaps have some custom init/profile script?
> 
> I guess the late binding is not necessary so patch like this might be okay.

I am using home-manager, https://github.com/cab404/home/blob/master/modules/gnome/system.nix, https://github.com/cab404/home/blob/master/modules/gnome/home.nix
