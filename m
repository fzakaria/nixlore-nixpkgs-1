From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.logrotate: remove deprecated options
Date: Wed, 30 Apr 2025 06:52:43 +0000
Message-ID: <402692.c2840986272@nixpkgs.nixlore.dev>
In-Reply-To: <402692@nixpkgs.nixlore.dev>
References: <402692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402692#issuecomment-2840986272
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realized this deprecation errors doesnt allow me to run this command:
>
> `nix eval .#nixosConfigurations.ymir.config.services.logrotate --json`

Why does this fail?

Removing these `mkRemovedOptionModule` won't break anything and will just make any upgrade from very old nixos errors more troublesome to debug, so it's not really a problem, but I think it's just papering over another bug...
