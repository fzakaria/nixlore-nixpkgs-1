From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] megatools: 1.11.1 -> 1.11.4
Date: Sun, 09 Feb 2025 13:53:01 +0000
Message-ID: <380603.rc1948111669@nixpkgs.nixlore.dev>
In-Reply-To: <380603.patch.ef60b68d62f3@nixpkgs.nixlore.dev>
References: <380603@nixpkgs.nixlore.dev> <380603.patch.ef60b68d62f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380603#discussion_r1948111669
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
> @@ -16,12 +16,12 @@
> [...]
> +  version = "1.11.3";
>  
>    src = fetchgit {
> -    url = "https://megous.com/git/megatools";
> +    url = "https://xff.cz/git/megatools";
>      rev = version;
> -    sha256 = "sha256-AdvQqaRTsKTqdfNfFiWtA9mIPVGuui+Ru9TUARVG0+Q=";
> +    sha256 = "sha256-z2BUSNXl0u+28TzhLmNjcgNVLBmr3m+FuRWr8o/EINw=";

```suggestion
    hash = "sha256-z2BUSNXl0u+28TzhLmNjcgNVLBmr3m+FuRWr8o/EINw=";
```
