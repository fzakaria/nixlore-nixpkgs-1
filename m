From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 21:55:57 +0000
Message-ID: <275281.rc1433221841@nixpkgs.nixlore.dev>
In-Reply-To: <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1433221841
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,127 @@
> [...]
> +        description = lib.mdDoc ''
> +          Whether to enable listening on the SSL port.
> +
> +          Refer to <https://jcorporation.github.io/myMPD/configuration/configuration-files#ssl-options>
> +          for more information.
> +        '';
> +        default = false;
> +      };

Please move `port` and `ssl` into `settings`

Example: https://github.com/NixOS/nixpkgs/blob/d02ffbbe834b5599fc5f134e644e49397eb07188/nixos/modules/services/web-apps/hedgedoc.nix#L72-L79
