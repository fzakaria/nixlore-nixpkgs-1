From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 31 Jul 2025 05:20:30 +0000
Message-ID: <287923.c3138594517@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-3138594517
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only problem could be that `pkgs.vuetorrent` is out of date for this config, but I highly doubt that.

you could also just grab pkgs.vuetorrent from unstable as well

to those wanting a backport, I'm not sure about the process there but if anyones willing to explain what (if anything) needs done to do so I'd be happy to. This has been in a working-enough state for quite some time so I'd assume itd be just fine
