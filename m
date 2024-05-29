From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update my system due to a weird bug with `systemd-boot-builder.py`
Date: Wed, 29 May 2024 09:02:04 +0000
Message-ID: <315547.c2136908970@nixpkgs.nixlore.dev>
In-Reply-To: <315547@nixpkgs.nixlore.dev>
References: <315547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315547#issuecomment-2136908970
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if you run `nix-env --list-generations -p /nix/var/nix/profiles/system` directly ?

It doesn't fail (also wrote in the original bug description).

Thanks @RaitoBezarius for (essentially) linking https://github.com/NixOS/nix/pull/10172 , I would have never reached that myself.
