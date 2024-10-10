From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: add option to overwrite generated configFile
Date: Thu, 10 Oct 2024 10:32:36 +0000
Message-ID: <340583.rc1795166392@nixpkgs.nixlore.dev>
In-Reply-To: <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
References: <340583@nixpkgs.nixlore.dev> <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340583#discussion_r1795166392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -109,6 +109,17 @@ in
> [...]
> +      type = types.path;
> +      default = configFile;
> +      defaultText = "Config file generated from other options.";
> +      description = ''
> +        Path to config file. If this option is set, it will override any
> +        configuration done using other options.
> +      '';
> +      example = "~/soju.conf";

That example won't work
