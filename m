From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comet-gog: init at 0-unstable-2024-05-25
Date: Sat, 06 Jan 2024 10:02:16 +0000
Message-ID: <278800.rc1443677850@nixpkgs.nixlore.dev>
In-Reply-To: <278800.rc1443650645@nixpkgs.nixlore.dev>
References: <278800@nixpkgs.nixlore.dev> <278800.rc1443650645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278800#discussion_r1443677850
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comet/package.nix b/pkgs/by-name/co/comet/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Open Source implementation of GOG Galaxy's Communication Service";
> +    homepage = "https://github.com/imLinguin/comet";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "comet";
> +    maintainers = with lib.maintainers; [ tomasajt ];

`buildPythonApplication` automatically inherits the `meta.platforms` from `python3` and AFAIK this app has support for all of those platforms
