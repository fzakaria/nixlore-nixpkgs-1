From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.7.0 -> 1.7.5
Date: Fri, 18 Oct 2024 13:28:40 +0000
Message-ID: <344895.rc1806494613@nixpkgs.nixlore.dev>
In-Reply-To: <344895.rc1795303636@nixpkgs.nixlore.dev>
References: <344895@nixpkgs.nixlore.dev> <344895.rc1795303636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344895#discussion_r1806494613
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapacitor/package.nix b/pkgs/by-name/ka/kapacitor/package.nix
> @@ -29,6 +30,7 @@ let
>        # Can be removed as soon as kapacitor depends on a newer version of `libflux`, cf:
>        # https://github.com/influxdata/kapacitor/blob/v1.7.0/go.mod#L26
>        ./fix-linting-error-on-unneeded-clone.patch
> +      ./0001-fix-build.patch

I don't think that's great. We may remove this on the next release.
