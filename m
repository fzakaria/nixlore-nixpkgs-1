From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Tue, 12 Mar 2024 04:04:14 +0000
Message-ID: <292632.c1990189146@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-1990189146
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can people affected by this please test #292748 ?

I'm still plagued by this issue, neither installing kcmutils nor the nuke script functions on my system (My lock file has nixpkgs at 73d699a6ff1e83df3fd6c1e60931e13667b8ae14). Anytime I rebuild my system with `nixos-rebuild switch` or `nixos-rebuild test`, it refreshes the list but I can't click on any of the icons and no apps open until either I restart the system or log out. Even the icons pinned to my task manager disappear aswell

 My flake: https://github.com/NovaViper/NixConfig
