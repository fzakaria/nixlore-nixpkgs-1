From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Wed, 02 Jul 2025 12:28:38 +0000
Message-ID: <414337.rc2179927873@nixpkgs.nixlore.dev>
In-Reply-To: <414337.rc2175589213@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.rc2175589213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2179927873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,161 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    assertions = [

Yeah, exactly. That's what I would do and should be a little more efficient.
