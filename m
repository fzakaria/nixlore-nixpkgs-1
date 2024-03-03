From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 8.0 -> 8.2
Date: Sun, 03 Mar 2024 20:10:57 +0000
Message-ID: <293073.rc1510382391@nixpkgs.nixlore.dev>
In-Reply-To: <293073.patch.4b3ee81a171e@nixpkgs.nixlore.dev>
References: <293073@nixpkgs.nixlore.dev> <293073.patch.4b3ee81a171e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293073#discussion_r1510382391
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -31,13 +31,13 @@ assert lib.assertMsg (stdenv.isLinux || !gamemodeSupport) "gamemodeSupport is on
> [...]
> +  version = "8.1";
>  
>    src = fetchFromGitHub {
>      owner = "PrismLauncher";
>      repo = "PrismLauncher";
>      rev = finalAttrs.version;
> -    hash = "sha256-WBajtfj3qAMq8zd2S53CQyHiyqtvffLOHOjmOpdALAA=";
> +    hash = "sha256-bO6xN1a4eOBKCBkn6lBwekO24JakkPW362UgZee/KMQ=";

```suggestion
    hash = "sha256-4VsoxZzi/EfEsnDvvwzg2xhj7j5B+k3gvaSqwJFDweE=";
```
