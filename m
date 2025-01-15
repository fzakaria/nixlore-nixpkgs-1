From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Wed, 15 Jan 2025 16:00:29 +0000
Message-ID: <369375.rc1916923603@nixpkgs.nixlore.dev>
In-Reply-To: <369375.rc1916541036@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.rc1916541036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1916923603
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> +  version = "0.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "mchehab";
> -    repo = "rasdaemon";
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    repo = finalAttrs.pname;

This is the first time I see something like this, so I don't have a strong opinion on this. Feel free to revert or keep it
