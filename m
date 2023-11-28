From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rex: add geospatial team to maintainers
Date: Tue, 28 Nov 2023 18:29:00 +0000
Message-ID: <270617.rc1408219094@nixpkgs.nixlore.dev>
In-Reply-To: <270617.patch.e1f3eed3fdb2@nixpkgs.nixlore.dev>
References: <270617@nixpkgs.nixlore.dev> <270617.patch.e1f3eed3fdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270617#discussion_r1408219094
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/t-rex/default.nix b/pkgs/servers/geospatial/t-rex/default.nix
> @@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://t-rex.tileserver.ch/";
>      changelog = "https://github.com/t-rex-tileserver/t-rex/blob/v${version}/CHANGELOG.md";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ sikmir ];
> +    maintainers = teams.geospatial.members;
>      mainProgram = "t_rex";
>      platforms = platforms.unix;
>      broken = true;  # https://github.com/t-rex-tileserver/t-rex/issues/302

https://github.com/t-rex-tileserver/t-rex/issues/302 fixed in upstream, perhaps we can apply the patch and unbreak.
