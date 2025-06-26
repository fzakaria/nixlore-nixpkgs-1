From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Thu, 26 Jun 2025 17:44:54 +0000
Message-ID: <414337.rc2169586236@nixpkgs.nixlore.dev>
In-Reply-To: <414337.rc2164940772@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.rc2164940772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2169586236
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,166 @@
> [...]
> +        default = "INFO";
> +        description = "The log level to use.";
> +      };
> +      env = lib.mkOption {
> +        type = with lib.types; attrsOf str;
> +        default = { };
> +        description = ''
> +          Environment variables Newt will use. See https://docs.fossorial.io/Pangolin/Configuration/config for more information.

Fixed
