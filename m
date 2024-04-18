From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Thu, 18 Apr 2024 17:14:45 +0000
Message-ID: <296686.rc1571114935@nixpkgs.nixlore.dev>
In-Reply-To: <296686.rc1570900314@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.rc1570900314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1571114935
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/grocy/default.nix b/pkgs/servers/grocy/default.nix
> @@ -1,40 +1,71 @@
> [...]
> +    prefetch-yarn-deps
> +  ];
> +
> +  # Upstream composer.json file is missing the name, description and license fields
> +  composerStrictValidation = false;
>  
>    # NOTE: if patches are created from a git checkout, those should be modified
>    # with `unixdos` to make sure those apply here.

It's like that since December 2020 and untouched in this PR :cry: 


https://github.com/NixOS/nixpkgs/commit/123f953c98aeb0b722768d4c7756c31057731f26
