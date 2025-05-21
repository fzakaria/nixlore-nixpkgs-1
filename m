From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages.apps: add theming_customcss
Date: Wed, 21 May 2025 10:08:43 +0000
Message-ID: <406521.rc2099898952@nixpkgs.nixlore.dev>
In-Reply-To: <406521.patch.4a4079404734@nixpkgs.nixlore.dev>
References: <406521@nixpkgs.nixlore.dev> <406521.patch.4a4079404734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406521#discussion_r2099898952
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
> @@ -31,13 +31,14 @@
> [...]
>  , "qownnotesapi": "agpl3Plus"
> +, "quota_warning": "agpl3Plus"
>  , "registration": "agpl3Plus"
>  , "richdocuments": "agpl3Only"
>  , "sociallogin": "agpl3Only"
>  , "spreed": "agpl3Plus"
>  , "tasks": "agpl3Plus"
> +, "theming_customcss": "agpl3Only"

This is wrong, the code is licensed AGPL-3.0-or-later: https://github.com/search?q=repo%3Anextcloud%2Ftheming_customcss%20agpl&type=code
The license field in the appinfo/info.xml is misleading as it does not distinguish between -only and -or-later.
