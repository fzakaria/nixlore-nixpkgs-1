From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Mon, 30 Jun 2025 17:39:20 +0000
Message-ID: <416148.rc2175584519@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2172165673@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2172165673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2175584519
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,617 @@
> [...]
> +        };
> +        log = {
> +          level = "INFO";
> +          format = "common";
> +        };
> +        certificatesResolvers = {
> +          letsencrypt = {
> +            acme =

This turned out to be more difficult than expected, so it's best to leave it for a future refactor.
