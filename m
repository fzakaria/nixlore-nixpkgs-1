From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tt-rss : Cleanup, better tests, mark plugins as broken
Date: Wed, 01 Jan 2025 23:33:17 +0000
Message-ID: <367736.rc1900477691@nixpkgs.nixlore.dev>
In-Reply-To: <367736.patch.d3ac26dcd183@nixpkgs.nixlore.dev>
References: <367736@nixpkgs.nixlore.dev> <367736.patch.d3ac26dcd183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367736#discussion_r1900477691
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
> @@ -30,13 +30,13 @@ stdenv.mkDerivation rec {
> [...]
> +    tests = { inherit (nixosTests) tt-rss; };
>      updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
>    };
>  
>    meta = with lib; {
>      description = "Web-based news feed (RSS/Atom) aggregator";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
