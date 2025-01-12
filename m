From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 21:16:53 +0000
Message-ID: <373201.rc1912538638@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912494592@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912494592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912538638
X-GitHub-Login: rnhmjoj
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

Uhm, I'm actually not sure what happens if you use flakes. I guess it will be completely ignored.
