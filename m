From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.6.0 -> 1.6.7
Date: Thu, 27 Jun 2024 16:14:34 +0000
Message-ID: <319391.rc1657428219@nixpkgs.nixlore.dev>
In-Reply-To: <319391.patch.afbd26bca8b6@nixpkgs.nixlore.dev>
References: <319391@nixpkgs.nixlore.dev> <319391.patch.afbd26bca8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319391#discussion_r1657428219
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
> @@ -6,23 +6,23 @@
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://octave.sourceforge.io/statistics/index.html";
> +    homepage = "https://packages.octave.org/statistics";
>      license = with licenses; [ gpl3Plus publicDomain ];
>      maintainers = with maintainers; [ KarlJoad ];
> -    description = "Additional statistics functions for Octave";
> +    description = "The Statistics package for GNU Octave.";

```suggestion
    description = "Statistics package for GNU Octave";
```
