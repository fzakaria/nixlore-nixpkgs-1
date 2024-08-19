From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Mon, 19 Aug 2024 06:47:07 +0000
Message-ID: <332719.c2295788058@nixpkgs.nixlore.dev>
In-Reply-To: <332719@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#issuecomment-2295788058
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I will see if I can find the time this week to look into adding support for this to sops-nix.
> 
> I think there already is logic to make this work in sops-nix with system-sysusers (probably gated behind `systemd.sysusers.enable`). Userborn right now is aliased to `systemd-sysusers.service` so if we just also enable whatever is done to make it work with sysusers, it should also just work with userborn.
> 
> cc @Mic92

Yes. I can add the same logic for this variant as well.
