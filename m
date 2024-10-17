From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelstone-han: 13.0.3 -> 16.0.3
Date: Thu, 17 Oct 2024 14:18:24 +0000
Message-ID: <348730.rc1804879459@nixpkgs.nixlore.dev>
In-Reply-To: <348730.r2375399517@nixpkgs.nixlore.dev>
References: <348730@nixpkgs.nixlore.dev> <348730.r2375399517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348730#discussion_r1804879459
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/babelstone-han/default.nix b/pkgs/data/fonts/babelstone-han/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "13.0.3";
> +  version = "16.0.2";
>  
>    src = fetchzip {
>      # upstream download links are unversioned, so hash changes
> -    url = "https://web.archive.org/web/20200210125314/https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";
> -    hash = "sha256-LLhNtHu2hh5DY2XVSrLuVzzR6OtMdSSHetyA0k1IFs0=";
> +    url = "https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";

We historically had to use an archive link here since the URL is unstable. It looks like upstream now has versioned URLs like https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan-16.0.2.zip, but that only the last two versions are kept. So I think we should still probably wait a little bit here for the Wayback Machine to stop being read‐only to use an archived link again here.
