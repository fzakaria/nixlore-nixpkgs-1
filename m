From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ludtwig: 0.8.0 -> 0.8.2
Date: Sat, 10 Feb 2024 16:56:05 +0000
Message-ID: <285799.rc1485199535@nixpkgs.nixlore.dev>
In-Reply-To: <285799.patch.9f51aec09c6a@nixpkgs.nixlore.dev>
References: <285799@nixpkgs.nixlore.dev> <285799.patch.9f51aec09c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285799#discussion_r1485199535
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/ludtwig/package.nix b/pkgs/by-name/lu/ludtwig/package.nix
> @@ -2,23 +2,23 @@
> [...]
> +  version = "0.8.2";
>  
>    src = fetchFromGitHub {
>      owner = "MalteJanz";
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-WF3tEf3SuXiH35Ny4RGLzvEW7yMsFcnVTX52e5qvK5g=";
> +    hash = "sha256-iDJvPgBmlca0hJnLrQcGJwlBeX8U1AX4D56gz13ieGg=";

```suggestion
    hash = "sha256-nNr0iis+wBd+xKJYQL7OWlQnU1DhKztsPHCq3+tX79w=";
```
