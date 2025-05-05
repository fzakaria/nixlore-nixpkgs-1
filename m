From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/k3b: remove module as obsolete"
Date: Mon, 05 May 2025 08:17:43 +0000
Message-ID: <404257.rc2073028107@nixpkgs.nixlore.dev>
In-Reply-To: <404257.patch.62958875f6e6@nixpkgs.nixlore.dev>
References: <404257@nixpkgs.nixlore.dev> <404257.patch.62958875f6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404257#discussion_r2073028107
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
> @@ -1,11 +1,53 @@
> [...]
> +  options.programs.k3b = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable k3b, the KDE disk burning application.
> +
> +        Additionally to installing `k3b` enabling this will

Wait was this always the case? Can we not patch k3b or something? This is awful.
