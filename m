From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Tue, 27 May 2025 15:49:10 +0000
Message-ID: <381432.rc2109566538@nixpkgs.nixlore.dev>
In-Reply-To: <381432.rc2109474318@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.rc2109474318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r2109566538
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -9,28 +9,50 @@ let
> [...]
> +
> +  args =
> +    if cfg.domainConfigs != { } then
> +      [
> +        "-f"
> +        "-l"
> +        "-p"
> +        cfg.socket

Hi,

Thanks you for your comment, I will look into it.
Personal opinion: I think this is good because it is clear and easy to understand. I am afraid that the request will complicate the module unnecessarily.

Best Regards
