From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.9.0 -> 2024.11.0
Date: Wed, 20 Nov 2024 01:14:18 +0000
Message-ID: <350601.rc1849365958@nixpkgs.nixlore.dev>
In-Reply-To: <350601.patch.82bb9f42b9d9@nixpkgs.nixlore.dev>
References: <350601@nixpkgs.nixlore.dev> <350601.patch.82bb9f42b9d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350601#discussion_r1849365958
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -28,7 +28,7 @@ buildNpmPackage rec {
>  
>    nodejs = nodejs_20;
>  
> -  npmDepsHash = "sha256-L7/frKCNlq0xr6T+aSqyEQ44yrIXwcpdU/djrhCJNNk=";
> +  npmDepsHash = "sha256-YzhCyNMvfXGmgOpl3qWj1Pqd1hY8CJ9QLwQds5ZMnqg=";
>  
>    nativeBuildInputs = [
>      (python3.withPackages (ps: with ps; [ setuptools ]))

`distutils` was required by https://github.com/electron/rebuild/issues/1116, from this release it builds without that and even without python3
```suggestion
```
