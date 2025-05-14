From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mobsf: init at 4.3.0
Date: Wed, 14 May 2025 07:13:15 +0000
Message-ID: <363017.rc2088219857@nixpkgs.nixlore.dev>
In-Reply-To: <363017.patch.803fc43b929e@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev> <363017.patch.803fc43b929e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017#discussion_r2088219857
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-play-scraper/default.nix b/pkgs/development/python-modules/google-play-scraper/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  build-system = [ poetry-core ];
> +
> +  # This package has tests, but almost all of them require an
> +  # internet connection
> +  pythonImportsCheck = [ "google_play_scraper" ];
> +
> +  meta = {
> +    description = "Google-Play-Scraper provides APIs to easily crawl the Google Play Store for Python without any external dependencies!";

```suggestion
    description = "Python library to scrape data from the Google Play Store";
```
