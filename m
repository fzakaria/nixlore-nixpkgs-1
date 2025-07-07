From: "Nexucis" <Nexucis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Mon, 07 Jul 2025 09:44:25 +0000
Message-ID: <411771.rc2189523187@nixpkgs.nixlore.dev>
In-Reply-To: <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.patch.944ef0ea3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2189523187
X-GitHub-Login: Nexucis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,127 @@
> [...]
> +    };
> +
> +    settings = mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +
> +        options = {
> +          schemas = {

in case this PR is still accurate, the schema config can be removed with the latest version (v0.51.x)
