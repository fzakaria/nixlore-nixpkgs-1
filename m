From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Thu, 18 Sep 2025 23:21:26 +0000
Message-ID: <404962.rc2361368722@nixpkgs.nixlore.dev>
In-Reply-To: <404962.rc2175551685@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.rc2175551685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2361368722
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  pkgs,
> +  playwright-driver,
> +  python3Packages,
> +  uwsgi,
> +}:
> +let
> +  pname = "linkding";
> +  version = "1.36.0";

The latest upstream version is now `1.42.0`. https://github.com/sissbruecker/linkding/releases/tag/v1.42.0
