From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrefine: init at 3.7.7
Date: Sat, 03 Feb 2024 13:25:43 +0000
Message-ID: <265959.rc1477065107@nixpkgs.nixlore.dev>
In-Reply-To: <265959.rc1477061749@nixpkgs.nixlore.dev>
References: <265959@nixpkgs.nixlore.dev> <265959.rc1477061749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265959#discussion_r1477065107
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +    dontNpmBuild = true;
> +    installPhase = ''
> +      mkdir -p $out
> +      (
> +        cd modules/core/3rdparty
> +        cp -r * $out/
> +      )

Oh yeah it probably mattered when I was doing a `ln -s` but less so now.
