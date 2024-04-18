From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Thu, 18 Apr 2024 17:38:00 +0000
Message-ID: <296686.rc1571141368@nixpkgs.nixlore.dev>
In-Reply-To: <296686.rc1570900314@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.rc1570900314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1571141368
X-GitHub-Login: mmarx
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

Yeah, sorry, I did not mean to criticise your work here (indeed, thank you for looking into this!), should have made it more explicit that this is simply a good opportunity to fix that typo as well.
