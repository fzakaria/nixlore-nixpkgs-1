From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openasar: unstable-2023-10-24 -> 0-unstable-2024-01-13, move out of discord, adpot, update script
Date: Tue, 30 Apr 2024 05:16:18 +0000
Message-ID: <307836.rc1584143835@nixpkgs.nixlore.dev>
In-Reply-To: <307836.patch.8852469565ce@nixpkgs.nixlore.dev>
References: <307836@nixpkgs.nixlore.dev> <307836.patch.8852469565ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307836#discussion_r1584143835
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
> @@ -40,11 +40,16 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = with lib; {
>      description = "Open-source alternative of Discord desktop's \"app.asar\".";
>      homepage = "https://openasar.dev";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ ];
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ jopejoe1 ];

Feel free to add me too :D
