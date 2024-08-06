From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-applets: unstable-2023-11-13 -> 1.0.0-alpha.1
Date: Tue, 06 Aug 2024 18:39:04 +0000
Message-ID: <332252.rc1705963698@nixpkgs.nixlore.dev>
In-Reply-To: <332252.patch.6c198371fe58@nixpkgs.nixlore.dev>
References: <332252@nixpkgs.nixlore.dev> <332252.patch.6c198371fe58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332252#discussion_r1705963698
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
> @@ -4,39 +4,47 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = "cosmic-applets";
> -    rev = "21fc43e5781a7fbe7e7f39a0b68963dc8c2d486d";
> -    hash = "sha256-WOUlYIh4a8qQhga4weKcuJYxNL5fa4FzNFuRB1T32oU=";
> +    rev = "epoch-${version}";
> +    hash = "sha256-3KaMG7sKaiJDIlP101/6YDHDwKRqJXHdqotNZlPhv8Q=";

```suggestion
    hash = "sha256-4KaMG7sKaiJDIlP101/6YDHDwKRqJXHdqotNZlPhv8Q=";
```
