From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] f2: 2.0.3 -> 2.1.1
Date: Sat, 17 May 2025 18:18:31 +0000
Message-ID: <407252.rc2094181457@nixpkgs.nixlore.dev>
In-Reply-To: <407252.rc2094179698@nixpkgs.nixlore.dev>
References: <407252@nixpkgs.nixlore.dev> <407252.rc2094179698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407252#discussion_r2094181457
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
> @@ -4,23 +4,23 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X=main.Version=${version}"
> +    "-X=github.com/ayoisaiah/f2/v2/app.VersionString=${finalAttrs.version}"
>    ];
>  
>    # has no tests

Thanks for pointing that out @jian-lin and @r-vdp. I'll make a PR soon.
