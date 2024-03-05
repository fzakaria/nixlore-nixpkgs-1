From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages.composer: 2.6.6 -> 2.7.1
Date: Tue, 05 Mar 2024 20:53:52 +0000
Message-ID: <288574.rc1513490145@nixpkgs.nixlore.dev>
In-Reply-To: <288574.rc1513465551@nixpkgs.nixlore.dev>
References: <288574@nixpkgs.nixlore.dev> <288574.rc1513465551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288574#discussion_r1513490145
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/php-script-utils.bash b/pkgs/build-support/php/hooks/php-script-utils.bash
> @@ -10,3 +11,26 @@ setComposeRootVersion() {
> [...]
> +            echo
> +            echo -e "\e[33mWARNING: composer files validation failed\e[0m"
> +            echo
> +            echo -e '\e[33mThe validation of the composer.json and composer.lock failed.\e[0m'
> +            echo -e '\e[33mMake sure that the file composer.lock is consistent with composer.json.\e[0m'
> +            echo
> +            echo -e '\e[33mThis check is not blocking, but it is recommended to fix the issue.\e[0m'
> +            echo

Thanks!

What do you think about this new PR?

https://github.com/NixOS/nixpkgs/pull/293582
