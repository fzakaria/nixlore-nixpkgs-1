From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 02 Jan 2025 10:29:50 +0000
Message-ID: <366194.rc1900735464@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1900735464
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nik4/package.nix b/pkgs/by-name/ni/nik4/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/Zverik/Nik4/releases/tag/v${version}";
> +    description = "Mapnik to image export";
> +    homepage = "https://github.com/Zverik/Nik4";
> +    license = lib.licenses.wtfpl;
> +    mainProgram = "nik4.py";
> +    maintainers = with lib.maintainers; [ Luflosi ];

Please add Geospatial team to the maintainers or even better, please [join](https://nixos.org/community/teams/geospatial/) our team if you are interested in geospatial software.
