From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 19:48:58 +0000
Message-ID: <347797.rc1876637512@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1875470931@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1875470931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876637512
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +          type = types.str;
> +          default = name;
> +          description = ''
> +            Name is used as a suffix for the service name.
> +            By default it takes the value you use for `<instance>` in:
> +            {option}`services.vpp.instances.<instance>`
> +          '';
> +        };

This option was taken word-for-word from the [authelia module](https://github.com/NixOS/nixpkgs/blob/e2605d0744c2417b09f8bf850dfca42fcf537d34/nixos/modules/services/security/authelia.nix#L19-L23), the `default = name;` line will already make the docs show `<name>` as the default value. IMO it should be fine as is.
