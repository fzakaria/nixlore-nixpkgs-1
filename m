From: "Sail0rd" <Sail0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kconf: refactor
Date: Fri, 04 Oct 2024 13:34:56 +0000
Message-ID: <345495.rc1787729792@nixpkgs.nixlore.dev>
In-Reply-To: <345495.rc1786563895@nixpkgs.nixlore.dev>
References: <345495@nixpkgs.nixlore.dev> <345495.rc1786563895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345495#discussion_r1787729792
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconf/package.nix b/pkgs/by-name/kc/kconf/package.nix
> @@ -14,14 +17,25 @@ buildGoModule rec {
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/particledecay/kconf/build.Version=${version}"
>    ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

what are you suggesting exactly ? I don't really see the purpose of this 😅
