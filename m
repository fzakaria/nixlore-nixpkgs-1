From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Mon, 30 Oct 2023 21:20:09 +0000
Message-ID: <264433.rc1376815547@nixpkgs.nixlore.dev>
In-Reply-To: <264433.rc1376749439@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.rc1376749439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1376815547
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +NixOS provides the `services.envfs.enable` option for mounting a virtual
> +filesystem in `/bin` and `/usr/bin`, which would resolve attempts at opening
> +files in global locations (like `/bin/bash`) based on the `PATH` variable of
> +the calling process:
> +
> +```nix
> +  services.envfs.enable = true;
> +```

Heh, that's really nice of you. I think that BuildXYZ is a bit too vapourware to be mentioned seriously, I would describe the general concept / idea at most. @Mic92 stuff are in a better shape and more production, we can add BuildXYZ once it's usable, for, e.g. nix-init at least IMHO.
