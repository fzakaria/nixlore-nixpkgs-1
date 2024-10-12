From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Sat, 12 Oct 2024 03:24:33 +0000
Message-ID: <334482.rc1797540300@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795812868@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795812868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1797540300
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      type = types.port;
> +      default = 3000;
> +      description = ''
> +        TCP port where pr-tracker socket listens.
> +      '';
> +    };
> +
> +    openFirewall = mkOption {

Do you have any examples of options like this elsewhere in nixpkgs?
