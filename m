From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/sysfs: init module
Date: Thu, 20 Mar 2025 23:51:38 +0000
Message-ID: <391329.c2741902932@nixpkgs.nixlore.dev>
In-Reply-To: <391329@nixpkgs.nixlore.dev>
References: <391329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391329#issuecomment-2741902932
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > sysctl has the same problem. I usually work around it by loading the kernel module already in the initrd.
> 
> Instead of relying on `systemd-tmpfiles`, I could create individual path units for every entry.

I have come up with a mostly working solution based on `systemd.path`, but I have yet to figure out a way to escape glob patterns for use in a shell script, without having to write a parser in Nix.
