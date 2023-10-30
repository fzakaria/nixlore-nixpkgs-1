From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix redirected and broken URLs
Date: Mon, 30 Oct 2023 21:52:09 +0000
Message-ID: <264442.rc1376840198@nixpkgs.nixlore.dev>
In-Reply-To: <264442.rc1376838472@nixpkgs.nixlore.dev>
References: <264442@nixpkgs.nixlore.dev> <264442.rc1376838472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264442#discussion_r1376840198
X-GitHub-Login: anthonyroussel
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

Oops, thanks for the review. I reverted the file.
