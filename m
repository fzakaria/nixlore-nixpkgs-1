From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: build from the sources
Date: Sat, 06 Jan 2024 11:10:21 +0000
Message-ID: <279051.rc1443692027@nixpkgs.nixlore.dev>
In-Reply-To: <279051.rc1443668205@nixpkgs.nixlore.dev>
References: <279051@nixpkgs.nixlore.dev> <279051.rc1443668205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279051#discussion_r1443692027
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/portfolio/default.nix b/pkgs/applications/office/portfolio/default.nix
> @@ -25,15 +26,21 @@ let
> [...]
> +  src = fetchFromGitHub {
> +    owner = "buchen";
> +    repo = "portfolio";
> +    rev = version;
> +    hash = "sha256-bZCWjJ0+yDu/oGGutebh5ZSaCF3lyn/ghSo73mpM8Po=";
>    };
>  
> +  mvnHash = "sha256-gbb/lhobNlAHggWIiAuPbQMYBak3b8F0mvLNEJ7sVOk=";

Indeed, sad. I'm going to close the PR, it was an opportunistic PR and I do not have the motivation to deal with some Maven shenanigan
