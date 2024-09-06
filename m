From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 16:56:50 +0000
Message-ID: <279011.rc1747443117@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1747375017@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1747375017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747443117
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +              example = "::";
> +              description = ''
> +                The address (IPv4, IPv6 or DNS) for the gancio server to listen on.
> +              '';
> +            };
> +            port = mkOption {
> +              type = types.port;
> +              default = 13120;

> Just telling me that what I need to know is not a technical reason

what does that sentence even mean?

> Point me to the docs then, that clarify on this.

You've pulled your own guidelines out of thin air and are nitting a PR that's half a year old over it. That's actively hostile to contributors and I've no intention of encouraging such behaviour in nixpkgs. If you have a followup PR please feel free to create one rather than blocking this one over something that just about every module already does.

> And stop marking threads as resolved that clearly aren't.

Nits should not be entertained.
