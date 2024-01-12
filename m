From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Fri, 12 Jan 2024 18:38:15 +0000
Message-ID: <267064.rc1450802435@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1438918752@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1438918752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1450802435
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

fba19fadf06ca6ca7c49d0986e37b6cb074d31d0
