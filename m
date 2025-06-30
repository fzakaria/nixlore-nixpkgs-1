From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: refresh package
Date: Mon, 30 Jun 2025 08:54:13 +0000
Message-ID: <421185.rc2174568020@nixpkgs.nixlore.dev>
In-Reply-To: <421185.rc2174555892@nixpkgs.nixlore.dev>
References: <421185@nixpkgs.nixlore.dev> <421185.rc2174555892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421185#discussion_r2174568020
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -1,300 +1,143 @@
> [...]
> -    maintainers = with lib.maintainers; [
> -      cholli
> -      ulrikstrid
> -      maeve-oake
> -      leleuvilela
> -      bricklou
> -    ];
> +    maintainers = with lib.maintainers; [ Soveu ];

The package was briefly removed due to there only being one maintainer. Then all these lovely people stepped up :D
