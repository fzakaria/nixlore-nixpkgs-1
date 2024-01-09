From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Tue, 09 Jan 2024 18:32:14 +0000
Message-ID: <267064.rc1446460414@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1438918752@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1438918752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1446460414
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Companion app for the BitBox02 hardware wallet";
> +    homepage = "https://bitbox.swiss/app/";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.tensor5 ];

I remember reading that it defaults to the package name.
