From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kapacitor: 1.7.0 -> 1.7.5
Date: Thu, 10 Oct 2024 12:10:27 +0000
Message-ID: <344895.rc1795303636@nixpkgs.nixlore.dev>
In-Reply-To: <344895.patch.d1b841519ccf@nixpkgs.nixlore.dev>
References: <344895@nixpkgs.nixlore.dev> <344895.patch.d1b841519ccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344895#discussion_r1795303636
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kapacitor/package.nix b/pkgs/by-name/ka/kapacitor/package.nix
> @@ -29,6 +30,7 @@ let
>        # Can be removed as soon as kapacitor depends on a newer version of `libflux`, cf:
>        # https://github.com/influxdata/kapacitor/blob/v1.7.0/go.mod#L26
>        ./fix-linting-error-on-unneeded-clone.patch
> +      ./0001-fix-build.patch

Could merge these two patches?
