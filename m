From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hareThirdParty.hare-toml: init at 0.1.0
Date: Mon, 18 Dec 2023 22:26:30 +0000
Message-ID: <271761.rc1430710112@nixpkgs.nixlore.dev>
In-Reply-To: <271761.rc1428852053@nixpkgs.nixlore.dev>
References: <271761@nixpkgs.nixlore.dev> <271761.rc1428852053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271761#discussion_r1430710112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-toml/default.nix b/pkgs/development/hare-third-party/hare-toml/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "PREFIX=${builtins.placeholder "out"}"
> +  ];
> +
> +  checkTarget = "check_local";
> +
> +  doCheck = true;
> +
> +  dontConfigure = true;

Does it need to be $out/src ? That's not a very standard location for built packages in nixpkgs.
