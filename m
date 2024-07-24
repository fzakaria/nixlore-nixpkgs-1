From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] komac: 2.2.1 -> 2.5.0 + add HeitorAugustoLN as a maintainer
Date: Wed, 24 Jul 2024 13:26:59 +0000
Message-ID: <329482.rc1689806425@nixpkgs.nixlore.dev>
In-Reply-To: <329482.rc1689091237@nixpkgs.nixlore.dev>
References: <329482@nixpkgs.nixlore.dev> <329482.rc1689091237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329482#discussion_r1689806425
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -45,7 +54,7 @@ rustPlatform.buildRustPackage {
>      homepage = "https://github.com/russellbanks/Komac";
>      changelog = "https://github.com/russellbanks/Komac/releases/tag/${src.rev}";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ kachick ];
> +    maintainers = with maintainers; [ kachick HeitorAugustoLN ];

You're welcome!
