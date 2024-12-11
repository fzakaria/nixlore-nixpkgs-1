From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Wed, 11 Dec 2024 11:50:43 +0000
Message-ID: <358647.rc1880036116@nixpkgs.nixlore.dev>
In-Reply-To: <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1880036116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,133 @@
> [...]
> +        description = "The port that DLS clients should connect to.";
> +      };
> +
> +      openFirewall = lib.mkEnableOption "opening the firewall for `fastapi-dls`";
> +    };
> +  };
> +
> +  ##### implementation

We don't need those comments, they are legacy
