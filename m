From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flclash: init at 0.8.62
Date: Thu, 26 Sep 2024 23:27:11 +0000
Message-ID: <344492.rc1777840567@nixpkgs.nixlore.dev>
In-Reply-To: <344492.rc1777135151@nixpkgs.nixlore.dev>
References: <344492@nixpkgs.nixlore.dev> <344492.rc1777135151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344492#discussion_r1777840567
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      rev = "refs/tags/v${version}";
> +      hash = "sha256-6S4o3v78s2m90nJ8AdeFCl0hTolQD2a6D/UwStEovEw=";
> +      fetchSubmodules = true;
> +    }).overrideAttrs
> +      (_: {
> +        GIT_CONFIG_COUNT = 1;
> +        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
> +        GIT_CONFIG_VALUE_0 = "git@github.com:";

We can't suppose that everyone have ssh key for github. Request upstream to change.
