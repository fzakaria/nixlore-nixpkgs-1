From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datalad: 1.0.2 -> 1.1.1, add tests
Date: Wed, 24 Jul 2024 06:04:32 +0000
Message-ID: <329398.rc1689185834@nixpkgs.nixlore.dev>
In-Reply-To: <329398.rc1688769111@nixpkgs.nixlore.dev>
References: <329398@nixpkgs.nixlore.dev> <329398.rc1688769111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329398#discussion_r1689185834
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/datalad/default.nix b/pkgs/applications/version-management/datalad/default.nix
> @@ -1,68 +1,86 @@
> [...]
>    pname = "datalad";
> -  version = "1.0.2";
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "datalad";
>      repo = pname;
>      rev = "refs/tags/${version}";

no, see https://discourse.nixos.org/t/why-is-the-r-ryantm-bot-using-refs-tags-in-the-version/20519
