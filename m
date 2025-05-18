From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picture-of-the-day: init at 1.4.3
Date: Sun, 18 May 2025 08:18:05 +0000
Message-ID: <405768.rc2094428974@nixpkgs.nixlore.dev>
In-Reply-To: <405768.patch.d2ddf042d944@nixpkgs.nixlore.dev>
References: <405768@nixpkgs.nixlore.dev> <405768.patch.d2ddf042d944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405768#discussion_r2094428974
X-GitHub-Login: Aleksanaa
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

desktop file and icon not installed. Also gresource isn't installed?
