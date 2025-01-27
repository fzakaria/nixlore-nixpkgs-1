From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mike: unstable-2023-05-06 -> 2.1.3
Date: Mon, 27 Jan 2025 22:05:39 +0000
Message-ID: <377110.rc1931247941@nixpkgs.nixlore.dev>
In-Reply-To: <377110.patch.6166a6667376@nixpkgs.nixlore.dev>
References: <377110@nixpkgs.nixlore.dev> <377110.patch.6166a6667376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377110#discussion_r1931247941
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mike/default.nix b/pkgs/development/python-modules/mike/default.nix
> @@ -2,59 +2,68 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "jimporter";
> -    repo = pname;
> -    rev = "300593c338b18f61f604d18457c351e166318020";
> -    hash = "sha256-Sjj2275IJDtLjG6uO9h4FbgxXTMgqD8c/rJj6iOxfuI=";
> +    repo = "mike";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
