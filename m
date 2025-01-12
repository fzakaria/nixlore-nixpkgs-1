From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 17:10:45 +0000
Message-ID: <373201.rc1912494592@nixpkgs.nixlore.dev>
In-Reply-To: <373201.r2545476559@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.r2545476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912494592
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -157,6 +157,30 @@ in
>        '';
>      };
> 
> +    source = lib.mkOption {
> +      type = lib.types.str;
> +      defaultText = "<nixpkgs>";

it is not sufficiently described for/if flakes are used. I would remove `defaultText`.
