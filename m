From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Mon, 10 Mar 2025 20:48:45 +0000
Message-ID: <357983.rc1988002237@nixpkgs.nixlore.dev>
In-Reply-To: <357983.rc1987923601@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.rc1987923601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1988002237
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -1,31 +1,40 @@
> [...]
> -    guessit
> +    teletype
>    ];
>  
> -  patches = [
> -    # requires specific old versions of dependencies which have been updated in nixpkgs
> -    ./remove_requirements.patch
> +  pythonRelaxDeps = true;

Like that, yes.
