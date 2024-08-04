From: "aurreland" <aurreland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Sun, 04 Aug 2024 04:43:27 +0000
Message-ID: <331491.rc1703039525@nixpkgs.nixlore.dev>
In-Reply-To: <331491.rc1702876776@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev> <331491.rc1702876776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#discussion_r1703039525
X-GitHub-Login: aurreland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +      "paint"
> +      "3d"
> +    ];
> +  };
> +
> +  unpackPhase = lib.mkIf stdenvNoCC.isDarwin ''
> +    7z x $src
> +  '';

Yes my bad seems to be a merge issue
