From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picture-of-the-day: init at 1.4.3
Date: Mon, 19 May 2025 01:03:45 +0000
Message-ID: <405768.rc2094691612@nixpkgs.nixlore.dev>
In-Reply-To: <405768.rc2094428974@nixpkgs.nixlore.dev>
References: <405768@nixpkgs.nixlore.dev> <405768.rc2094428974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405768#discussion_r2094691612
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picture-of-the-day/package.nix b/pkgs/by-name/pi/picture-of-the-day/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "--skip=images::sources::apod::tests::fetch_apod"
> +    "--skip=images::sources::bing::tests::fetch_daily_images"
> +    "--skip=images::sources::epod::tests::fetch_picture_of_the_day"
> +    "--skip=images::sources::epod::tests::scrape_page_with_asset_link_and_photographer"
> +    "--skip=images::sources::epod::tests::scrape_page_without_asset_link_and_copyright"
> +    "--skip=images::sources::wikimedia::tests::featured_image"
> +  ];
> +

hmm seems like they don't use a real build system and just rely on things being in the path.
