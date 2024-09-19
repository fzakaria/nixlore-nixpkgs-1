From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autopair: 1.0 -> 1.0-unstable-2024-07-14
Date: Thu, 19 Sep 2024 20:43:04 +0000
Message-ID: <340743.rc1767567373@nixpkgs.nixlore.dev>
In-Reply-To: <340743.rc1767560549@nixpkgs.nixlore.dev>
References: <340743@nixpkgs.nixlore.dev> <340743.rc1767560549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340743#discussion_r1767567373
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-autopair/default.nix b/pkgs/shells/zsh/zsh-autopair/default.nix
> @@ -2,17 +2,15 @@
> [...]
>      repo = "zsh-autopair";
> -    rev = "v${version}";
> -    sha256 = "1h0vm2dgrmb8i2pvsgis3lshc5b0ad846836m62y8h3rdb3zmpy1";
> +    rev = "449a7c3d095bc8f3d78cf37b9549f8bb4c383f3d";
> +    hash = "sha256-3zvOgIi+q7+sTXrT+r/4v98qjeiEL4Wh64rxBYnwJvQ=";
>    };
>  
> -  strictDeps = true;

Since there's no `buildInputs` nor `nativeBuildInputs`, I thought it wouldn't matter much in this case. Just a cleanup ^^.
