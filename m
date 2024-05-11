From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 12.18 -> 12.19, 13.14 -> 13.15, 14.11 -> 14.12, 15.6 -> 15.7, 16.2 -> 16.3, fix CVE-2024-4317 for 14+
Date: Sat, 11 May 2024 16:23:50 +0000
Message-ID: <310580.rc1597473433@nixpkgs.nixlore.dev>
In-Reply-To: <310580.rc1597284693@nixpkgs.nixlore.dev>
References: <310580@nixpkgs.nixlore.dev> <310580.rc1597284693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310580#discussion_r1597473433
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -516,6 +516,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
>      Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
>  
> +- `postgresql_12` will be EOL on Nov. 14 2024 which is within the lifetime of 24.05. Thus it has been dropped.
> +

Thanks, very much appreciated!

> We should document it though.

I can write something up regarding this "when is postgresql considered EOL" and open a PR. Would a `README.md` in the postgresql's expression folder be the right place to put that?
