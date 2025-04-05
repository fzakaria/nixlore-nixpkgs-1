From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.langgraph*: fix `updateScript`, upgrade to latest
Date: Sat, 05 Apr 2025 16:53:49 +0000
Message-ID: <396103.rc2029922786@nixpkgs.nixlore.dev>
In-Reply-To: <396103.rc2029821376@nixpkgs.nixlore.dev>
References: <396103@nixpkgs.nixlore.dev> <396103.rc2029821376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396103#discussion_r2029922786
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
> @@ -1,24 +1,27 @@
> [...]
>  
> -  # for update script
> -  langgraph-sdk,
> +  # dependencies
> +  click,
> +
> +  # build-system
> +  poetry-core,

Done
