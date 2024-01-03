From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Wed, 03 Jan 2024 21:48:38 +0000
Message-ID: <278529.rc1440991969@nixpkgs.nixlore.dev>
In-Reply-To: <278529@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1440991969
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libguytools/default.nix b/pkgs/development/libraries/libguytools/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A small programming toolbox";
> +    mainProgram = "libguytools";
> +    homepage = "https://libguytools.sourceforge.io";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.unix;
> +    license = licenses.gpl2;

According to the [file header](https://sourceforge.net/p/libguytools/code/HEAD/tree/tags/tools-2.1.0/toolerror.cpp#l20) is the license `GPLv2+`. 

```suggestion
    license = licenses.gpl2Plus;
```
