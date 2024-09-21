From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forecast: init at 0-unstable-2024-09-23
Date: Sat, 21 Sep 2024 19:34:40 +0000
Message-ID: <340297.rc1769643456@nixpkgs.nixlore.dev>
In-Reply-To: <340297.rc1759652797@nixpkgs.nixlore.dev>
References: <340297@nixpkgs.nixlore.dev> <340297.rc1759652797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340297#discussion_r1769643456
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    VERGEN_GIT_COMMIT_DATE = commitDate;
> +    VERGEN_GIT_SHA = src.rev;
> +  };
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/${meta.mainProgram} \
> +      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share" \
> +      --prefix LD_LIBRARY_PATH : "${

@SuperSandro2000 are you fine with keeping it like this ?
