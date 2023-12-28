From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Thu, 28 Dec 2023 13:54:17 +0000
Message-ID: <277116.rc1437682352@nixpkgs.nixlore.dev>
In-Reply-To: <277116.rc1437091932@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.rc1437091932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1437682352
X-GitHub-Login: wykurz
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

Thanks. I added the MIT license to the github repo.
