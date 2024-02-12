From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.9 -> 1.11
Date: Mon, 12 Feb 2024 12:14:51 +0000
Message-ID: <286273.rc1486102133@nixpkgs.nixlore.dev>
In-Reply-To: <286273.rc1484097871@nixpkgs.nixlore.dev>
References: <286273@nixpkgs.nixlore.dev> <286273.rc1484097871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286273#discussion_r1486102133
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -228,6 +228,9 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    - The `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
>      Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
>  
> +- The `crystal` package has been updated to 1.11.x, which has some breaking changes.

~~Maybe link to https://github.com/crystal-lang/crystal/blob/fda656c7134138e013e89281e74a4f3761b53fd7/CHANGELOG.md#1110-2024-01-08 and say to look at it if you are affected?~~

This was already linked in the latest version. I just missed it! :sweat_smile:
