From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zcfan: init
Date: Mon, 18 Aug 2025 06:51:26 +0000
Message-ID: <433230.rc2281453748@nixpkgs.nixlore.dev>
In-Reply-To: <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
References: <433230@nixpkgs.nixlore.dev> <433230.patch.d83299017ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433230#discussion_r2281453748
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250818065126.kt25OPni0y_xMrvf24N8DtOoeIwDmBgszdX4KaWz51I@z>

> diff --git a/nixos/modules/services/hardware/zcfan.nix b/nixos/modules/services/hardware/zcfan.nix
> @@ -0,0 +1,59 @@
> [...]
> +        description = ''
> +          Optional lines added verbatim to the configuration file.
> +          Before changing this, read the {manpage}`zcfan(1)`
> +          and project's readme at
> +          https://github.com/cdown/zcfan/tree/master?tab=readme-ov-file#usage
> +        '';
> +      };
> +    };

As part of the service options we could also provide a option to pass an absolute path to an existing zcfan.conf file and add an assertion that would be triggered if both settings and configFile were specified
