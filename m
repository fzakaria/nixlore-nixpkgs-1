From: "Thomas131" <Thomas131@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: drop hard dependency on openconnect and cleanup plugin handling
Date: Sun, 11 Jan 2026 15:00:19 +0000
Message-ID: <421042.rc2679677575@nixpkgs.nixlore.dev>
In-Reply-To: <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev> <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042#discussion_r2679677575
X-GitHub-Login: Thomas131
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -220,30 +225,37 @@ in
> [...]
>            in
>            types.listOf networkManagerPluginPackage;
>          default = [ ];
> -        description = ''
> -          List of NetworkManager plug-ins to enable.
> -          Some plug-ins are enabled by the NetworkManager module by default.
> +        example = literalExpression ''
> +          [

Sorry, I am a total noob. Should the example include the `with pkgs;` ? Took me quite a while to figure out.
