From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autocorrect: 2.14.0 -> 2.14.1, add definfo as maintainer
Date: Mon, 30 Jun 2025 14:46:40 +0000
Message-ID: <421070.rc2175255896@nixpkgs.nixlore.dev>
In-Reply-To: <421070.patch.0f53b0157532@nixpkgs.nixlore.dev>
References: <421070@nixpkgs.nixlore.dev> <421070.patch.0f53b0157532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421070#discussion_r2175255896
X-GitHub-Login: fpletz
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

A tag is available in the repo, so we should use it. :smile: 
```suggestion
    tag = "v${finalAttrs.version}";
```
