From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmars: init at 0.9.4
Date: Tue, 12 Nov 2024 02:12:49 +0000
Message-ID: <347177.rc1837390431@nixpkgs.nixlore.dev>
In-Reply-To: <347177.patch.98cf6cd0b5f0@nixpkgs.nixlore.dev>
References: <347177@nixpkgs.nixlore.dev> <347177.patch.98cf6cd0b5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347177#discussion_r1837390431
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmars/package.nix b/pkgs/by-name/pm/pmars/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +      and as an assembly language teaching aid. pMARS is under active development by a group of Core War enthusiasts who
> +      put a lot of time into this project.
> +    '';
> +    homepage = "http://www.koth.org/pmars/";
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "pmars";
> +    maintainers = with lib.maintainers; [ OPNA2608 ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.unix;
    badPlatforms = lib.optionals enableXwinGraphics lib.platforms.darwin;
```
