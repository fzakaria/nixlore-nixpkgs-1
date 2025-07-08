From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 08 Jul 2025 05:10:25 +0000
Message-ID: <398587.rc2191491202@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2191432863@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2191432863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2191491202
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/settings.nix b/nixos/modules/services/networking/firewalld/settings.nix
> @@ -0,0 +1,147 @@
> [...]
> +    '';
> +    default = { };
> +    type = submodule {
> +      freeformType = format.type;
> +      options = {
> +        DefaultZone = mkOption {
> +          type = nonEmptyStr;
> +          description = "";

There isn't a way to override default config (ours will override it), so we need to keep these here.  I'll add docs.
