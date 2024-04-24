From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-notify: 0-unstable-2024-03-19 -> 0-unstable-2024-04-24
Date: Wed, 24 Apr 2024 14:52:12 +0000
Message-ID: <306474.rc1578030662@nixpkgs.nixlore.dev>
In-Reply-To: <306474.rc1577974965@nixpkgs.nixlore.dev>
References: <306474@nixpkgs.nixlore.dev> <306474.rc1577974965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306474#discussion_r1578030662
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-notify/package.nix b/pkgs/by-name/gh/gh-notify/package.nix
> @@ -23,12 +23,12 @@ let
> [...]
> +  version = "0-unstable-2024-04-24";
>  
>    src = fetchFromGitHub {
>      owner = "meiji163";
>      repo = "gh-notify";
> -    rev = "0d8fa377d79cfef0f66d2f03a5921a5e598e6807";
> +    rev = "5c2db4cffe39f312d25979dc366f2bc219def9a2";
>      hash = "sha256-Ao6gUtgW7enVlWBQhlQDc8ZW/gP90atc2F4rDNUnjj8=";

Whoops forgot to commit it, thanks.
