From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Fri, 02 Aug 2024 23:17:13 +0000
Message-ID: <331560.rc1702392565@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1700877139@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1700877139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1702392565
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -47,12 +47,30 @@ getAllOutputNames() {
> [...]
> +#   0   Error
> +#   1   Warn
> +#   2   Notice
> +#   3   Info
> +#   4   Talkative
> +#   5   Chatty
> +#   6   Debug
> +#   7   Vomit

Done.
