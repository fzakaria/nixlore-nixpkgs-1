From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 27 Dec 2023 14:57:20 +0000
Message-ID: <277116.rc1437091932@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1437091932
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    "--skip=copy::copy_tests::check_default_mode"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Tools to efficiently copy, remove and link large filesets.";
> +    homepage = "https://github.com/wykurz/rcp";
> +    changelog = "https://github.com/wyurz/rcp/releases/tag/${version}";
> +    license = with licenses; [ unlicense /* or */ mit ];

```suggestion
    # repo has no license, but crates.io says it's MIT
    license = with licenses; [ mit ];
    mainProgram = "rcp";
```

`Unlicense` is a license, and I know this packages a bunch of programs, but as the name of the repo is `rcp`, it could be set as the main program.
