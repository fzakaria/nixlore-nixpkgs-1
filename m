From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nik4: init at 1.8
Date: Thu, 02 Jan 2025 10:31:11 +0000
Message-ID: <366194.rc1900736488@nixpkgs.nixlore.dev>
In-Reply-To: <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
References: <366194@nixpkgs.nixlore.dev> <366194.patch.cc192b69143c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366194#discussion_r1900736488
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openstreetmap-carto/package.nix b/pkgs/by-name/op/openstreetmap-carto/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "General-purpose OpenStreetMap mapnik style, in CartoCSS";
> +    homepage = "https://github.com/gravitystorm/openstreetmap-carto";
> +    license = lib.licenses.cc0;
> +    maintainers = with lib.maintainers; [ Luflosi ];

Please add Geospatial team to the maintainers or even better, please [join](https://nixos.org/community/teams/geospatial/) our team if you are interested in geospatial software.
