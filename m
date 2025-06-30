From: "definfo" <definfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autocorrect: 2.14.0 -> 2.14.1, add definfo as maintainer
Date: Mon, 30 Jun 2025 16:32:14 +0000
Message-ID: <421070.rc2175480331@nixpkgs.nixlore.dev>
In-Reply-To: <421070.rc2175255896@nixpkgs.nixlore.dev>
References: <421070@nixpkgs.nixlore.dev> <421070.rc2175255896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421070#discussion_r2175480331
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autocorrect/package.nix b/pkgs/by-name/au/autocorrect/package.nix
> @@ -4,24 +4,19 @@
> [...]
> +  version = "2.14.1";
>  
>    src = fetchFromGitHub {
>      owner = "huacnlee";
>      repo = "autocorrect";
> -    rev = "v${version}";
> -    sha256 = "sha256-Tqg0awxRtzqAVTTVrmN0RDTQvYJllejx8V94jTreZyI=";
> +    rev = "5af1bc295d48b0fd04f7dbc35ea99d479f682e78";

This is unavailable since there was no Cargo.lock at that time ...
Whatever I will adopt this at the next release. Thanks.
