From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Wed, 10 Jan 2024 20:31:22 +0000
Message-ID: <267064.rc1447935731@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1438918752@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1438918752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1447935731
X-GitHub-Login: Janik-Haag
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

yes but:
> trace: warning: getExe: Package "qdmr-0.11.3" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".

![image](https://github.com/NixOS/nixpkgs/assets/80165193/be865944-1819-4439-9ab3-d925f295f46c)
