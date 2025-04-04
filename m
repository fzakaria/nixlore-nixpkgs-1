From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Fri, 04 Apr 2025 21:18:26 +0000
Message-ID: <396103.rc2029448363@nixpkgs.nixlore.dev>
In-Reply-To: <396103.patch.412cfc3ee3cf@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.patch.412cfc3ee3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2029448363
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
> @@ -2,24 +2,33 @@
> [...]
> +  # build system
> +  poetry-core,
> +
> +  # dependencies
>    langgraph-checkpoint,
> -  langgraph-sdk,
> -  orjson,
> +  # orjson,

Let's remove this if it is not needed
