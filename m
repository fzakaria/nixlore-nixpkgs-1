From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sat, 04 Oct 2025 11:54:50 +0000
Message-ID: <408168.rc2403934833@nixpkgs.nixlore.dev>
In-Reply-To: <408168.rc2384014034@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.rc2384014034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2403934833
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
> @@ -23,6 +23,11 @@ buildGoModule rec {
>      })
>    ];
>  
> +  postInstall = ''
> +    cp ${src}/docopts.sh $out/bin/docopts.sh
> +    chmod +x $out/bin/docopts.sh

I made a mistake while editing. By "so maybe a comment here isn't that helpful" I meant I thought of adding a comment to explain what `docopts.sh` is.

Force pushing is correct.
