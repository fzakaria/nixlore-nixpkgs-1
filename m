From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Jul 2024 11:49:12 +0000
Message-ID: <299309.rc1670378057@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1659022308@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1659022308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1670378057
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -156,18 +155,12 @@ let
> [...]
>              server = {
> -              host = mkOption {
> +              address = mkOption {
>                  type = types.str;
> -                default = "localhost";
> -                example = "0.0.0.0";
> +                default = "tcp://:9091/";
> +                example = "unix:///var/run/authelia.sock";

> I tried and did not manage to make it working. Do you have a complete authelia config example available on github ?

What are you having your issue with @hatch01?

Have you had a working configuration with authelia on a subpath before?

I do have a working configuration. It's part of a larger approach, that I'm looking at open-sourcing real soon (tm). If you'd be interested in having a look at that, possibly helping out, I'm happy to share privately. Feel free to DM.
