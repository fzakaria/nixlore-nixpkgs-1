From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 09 Apr 2024 07:06:06 +0000
Message-ID: <294641.c2044285803@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2044285803
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would like to divide it into two module: `programs.sunshine` and `services.sunshine`. Some people(like me) may only want to start it manually form terminal unusually, instaed of a systemd service or `programs.sunshine` and `programs.sunshine.autoStart` like
> > https://github.com/NixOS/nixpkgs/blob/0a5801395a69ae214be3faf5fc67e2a866ea4117/nixos/modules/programs/clash-verge.nix#L7
> 
> Fair ask -- this is not my use case, unfortunately -- not sure I'll have time to add/test it here. Could certainly be added with a later PR though.

At least please use `programs.sunshine` , or the later PR should add an alias for ranaming `services.sunshine` to `programs.sunshine`
