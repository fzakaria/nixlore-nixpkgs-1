From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 04 Sep 2024 09:16:47 +0000
Message-ID: <332699.rc1743371462@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742723542@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742723542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1743371462
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/config.nix b/nixos/modules/services/taler/config.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +{
> +  options.services.taler.settings = lib.mkOption {
> +    type = lib.types.submodule {
> +      freeformType = settingsFormat.type;
> +      options = {
> +        # Should these be in here?
> +        # Should these even be configurable?

What do you think @Atemu ?
