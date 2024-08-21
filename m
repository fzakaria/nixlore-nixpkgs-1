From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warp-taskbar crashes because GTK or does not find its files.
Date: Wed, 21 Aug 2024 10:56:58 +0000
Message-ID: <336280.c2301767335@nixpkgs.nixlore.dev>
In-Reply-To: <336280@nixpkgs.nixlore.dev>
References: <336280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336280#issuecomment-2301767335
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you do a mini conf snippet ?
> 
> > You'll have to use the included warp-taskbar user service which works around the hard-coded `/usr` bindings. I have a PR up to bump cloudflare-warp to the latest release btw, #336116

I guess it depends on how you manage user config. 

You can just `systemctl --user enable --now warp-taskbar` tho.
