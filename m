From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.5.57 -> 1.6.30
Date: Fri, 25 Oct 2024 17:23:18 +0000
Message-ID: <349683.rc1817084962@nixpkgs.nixlore.dev>
In-Reply-To: <349683.r2395945539@nixpkgs.nixlore.dev>
References: <349683@nixpkgs.nixlore.dev> <349683.r2395945539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349683#discussion_r1817084962
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/deno.nix b/pkgs/development/libraries/quarto/deno.nix
> @@ -0,0 +1,125 @@
> [...]
> +      Deno explicitly takes on the role of both runtime and package manager.
> +      It uses a standard browser-compatible protocol for loading modules: URLs.
> +      Among other things, Deno is a great replacement for utility scripts that may have been historically written with
> +      bash or python.
> +    '';
> +    license = licenses.mit;
> +    mainProgram = "deno";
> +    maintainers = with maintainers; [ jk ];

```suggestion
    maintainers = with maintainers; [ ];
```

I'm afraid I'm not up for helping maintain this release as I think it'll be more trouble than it's worth.
