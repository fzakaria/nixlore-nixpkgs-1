From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beets: 2.3.0 -> 2.3.1
Date: Wed, 14 May 2025 16:50:48 +0000
Message-ID: <407003.rc2089357373@nixpkgs.nixlore.dev>
In-Reply-To: <407003.rc2089201234@nixpkgs.nixlore.dev>
References: <407003@nixpkgs.nixlore.dev> <407003.rc2089201234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407003#discussion_r2089357373
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -31,25 +31,25 @@ lib.makeExtensible (
> [...]
>          owner = "beetbox";
>          repo = "beets";
> -        rev = "250b0da900c095a09bedc1a0717381010c01a3c6";
> -        hash = "sha256-mH3m2O+q5Ys9DJD3ulmhViyf/VPEpHevjmNerVe327s=";
> +        rev = "d487d675b9115672c484eab8a6729b1f0fd24b68";
> +        hash = "sha256-INxL2XDn8kwRYYcZATv/NdLmAtfQvxVDWKB1OYo8dxY=";
>        };
>      };

> Having an alias of `beets-stable` but using `tag` instead of `rev` is a little bit odd. My guess is that you did it like this is because of an auto-updater, right?

I did this because at the moment there is not even a single commit past the `v2.3.1` tag :). Would you have liked the `version` attribute to be `2.3.1-unstable-2025-14-05`? That'd be a bit odd too IMO but I don't mind that much.
