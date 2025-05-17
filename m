From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] f2: 2.0.3 -> 2.1.1
Date: Sat, 17 May 2025 18:07:44 +0000
Message-ID: <407252.rc2094180079@nixpkgs.nixlore.dev>
In-Reply-To: <407252.rc2094179698@nixpkgs.nixlore.dev>
References: <407252@nixpkgs.nixlore.dev> <407252.rc2094179698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407252#discussion_r2094180079
X-GitHub-Login: r-vdp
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

Seems like it just needs some additional check inputs.
