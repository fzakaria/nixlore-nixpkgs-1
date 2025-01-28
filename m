From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorstorm: 2.0.0 -> 2.0.0-unstable-2025-01-17
Date: Tue, 28 Jan 2025 08:48:11 +0000
Message-ID: <377279.rc1931749294@nixpkgs.nixlore.dev>
In-Reply-To: <377279.rc1931735184@nixpkgs.nixlore.dev>
References: <377279@nixpkgs.nixlore.dev> <377279.rc1931735184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377279#discussion_r1931749294
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorstorm/package.nix b/pkgs/by-name/co/colorstorm/package.nix
> @@ -2,30 +2,39 @@
> [...]
> +    hash = "sha256-6D+aNcjJksv7E9RJB9fnzgzvGoUPXV4Shz5wLu5YHtg=";
>    };
>  
> +  patches = [
> +    # Fixes a use-after-free segfault.
> +    # See https://github.com/benbusby/colorstorm/pull/15#discussion_r1930406581
> +    # and upstream PR https://github.com/NixOS/nixpkgs/pull/377279
> +    ./0001-fix-segfault.patch

On the contrary, adding small patches to nixpkgs is without much consequence and also we don't even know if the upstream PR will be merged as-is and the commit the patch would then reference might disappear. Resolving this discussion.
