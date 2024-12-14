From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sat, 14 Dec 2024 08:56:44 +0000
Message-ID: <362278.rc1884985787@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.bccae9e7c0f2@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.bccae9e7c0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1884985787
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -236,31 +236,54 @@ the upstream repository and you are inside it.
> [...]
>  
> -Next, use `nuget-to-nix` tool provided in nixpkgs to generate a lockfile to `deps.nix` from
> +Next, use `nuget-to-json` tool provided in nixpkgs to generate a lockfile to `deps.json` from
>  the packages inside the `out` directory.
>  
>  ```bash
> -$ nuget-to-nix out > deps.nix
> +$ nuget-to-json out > deps.nix

```suggestion
$ nuget-to-json out > deps.json
```
