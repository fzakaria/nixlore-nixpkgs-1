From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Wed, 23 Jul 2025 14:32:36 +0000
Message-ID: <416148.rc2225800136@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223929986@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223929986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2225800136
X-GitHub-Login: SigmaSquadron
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

No idea if this is actually better, but it is different. 🙃
