From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Mon, 30 Oct 2023 21:50:01 +0000
Message-ID: <264442.rc1376838472@nixpkgs.nixlore.dev>
In-Reply-To: <264442.r1705130868@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.r1705130868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1376838472
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psalm/composer.lock b/pkgs/development/php-packages/psalm/composer.lock
> @@ -675,7 +675,7 @@
>                  {
>                      "name": "Christian Weiske",
>                      "email": "cweiske@cweiske.de",
> -                    "homepage": "http://github.com/cweiske/jsonmapper/",
> +                    "homepage": "https://github.com/cweiske/jsonmapper/",

Can you please revert this change? This file is not meant to be manually modified and this shouldn't be touched. There's a lot of chance that touching this will have an impact since the checksum of the file would be different.
