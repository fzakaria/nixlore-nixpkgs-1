From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 14:29:02 +0000
Message-ID: <416148.rc2225790386@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223929986@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223929986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2225790386
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +            !builtins.elem attrName [
> +              "gerbilEnvironmentFile"
> +              "dnsProvider"
> +              "traefikEnvironmentFile"
> +            ]
> +          ) (builtins.attrNames cfg)
> +        )
> +      ++ [

Credits to @SigmaSquadron for coming up with a clever way to not have to filter!
