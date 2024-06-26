From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Wed, 26 Jun 2024 14:45:17 +0000
Message-ID: <300917.rc1655017064@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1655017064
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/crabfit.nix b/nixos/modules/services/web-apps/crabfit.nix
> @@ -0,0 +1,171 @@
> [...]
> +      };
> +
> +      port = mkOption {
> +        type = port;
> +        default = 3000;
> +        description = ''
> +          The internal listening port of the API.
> +        '';

Sorry for bumping the closed thread, but I had a hard time comprehending `man configuration.nix`, so: this `port` isn't to be accessed by the frontend (as in from the browser) is it? In particular, if I'm reverseProxying the frontend from another machine, do I have to reverse-proxy the api?
