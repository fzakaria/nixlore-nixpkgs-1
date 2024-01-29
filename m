From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.30.3 -> 0.31.0
Date: Mon, 29 Jan 2024 06:13:27 +0000
Message-ID: <284675.rc1469117166@nixpkgs.nixlore.dev>
In-Reply-To: <284675.patch.220bea007554@nixpkgs.nixlore.dev>
References: <284675@nixpkgs.nixlore.dev> <284675.patch.220bea007554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284675#discussion_r1469117166
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark/default.nix b/pkgs/development/libraries/cmark/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.31.0";
>  
>    src = fetchFromGitHub {
>      owner = "commonmark";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-/7TzaZYP8lndkfRPgCpBbazUBytVLXxqWHYktIsGox0=";
> +    sha256 = "sha256-GBesKTp9DqoFAmCc0RB+XePvzV9g+w+oyrD1nCgyklI=";

```suggestion
    hash = "sha256-GBesKTp9DqoFAmCc0RB+XePvzV9g+w+oyrD1nCgyklI=";
```
