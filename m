From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sat, 14 Dec 2024 23:57:38 +0000
Message-ID: <364325.rc1885430304@nixpkgs.nixlore.dev>
In-Reply-To: <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.patch.152ca0510ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885430304
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -1,33 +1,46 @@
> [...]
> -  version = "0.1.5";
> +  version = "0.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "sandreas";
> -    repo = pname;
> +    repo = "tone";
>      rev = "v${version}";

Nit
```suggestion
    rev = "refs/tags/v${version}";
```
