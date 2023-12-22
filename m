From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinnamon: gpaste-reloaded applet not working
Date: Fri, 22 Dec 2023 11:54:12 +0000
Message-ID: <276028.c1867598816@nixpkgs.nixlore.dev>
In-Reply-To: <276028@nixpkgs.nixlore.dev>
References: <276028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276028#issuecomment-1867598816
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding     `services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gnome.gpaste ];` did not fix the issue

Hmmm, does not really use any of the spices applets, ~~might take me a while to actually test~~ testing now. Does sessionPath actually work right now? e.g.

https://github.com/NixOS/nixpkgs/blob/afadc52e8084f5d072115ca19ace1f6e662897a1/nixos/modules/services/x11/desktop-managers/cinnamon.nix#L83

I wonder if it should be... `X-Cinnamon`...

probably also right click the bottom panel - Looking glass to launch Melange, and check what `imports.gi.GIRepository.Repository.get_search_path()` is
