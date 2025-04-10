From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: move to by-name, cleanup
Date: Thu, 10 Apr 2025 11:39:47 +0000
Message-ID: <397405.rc2037150313@nixpkgs.nixlore.dev>
In-Reply-To: <397405.patch.05304f5bbb9d@nixpkgs.nixlore.dev>
References: <397405@nixpkgs.nixlore.dev> <397405.patch.05304f5bbb9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397405#discussion_r2037150313
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -82,14 +86,14 @@ stdenv.mkDerivation rec {
> [...]
> -      python.pythonOnBuildForHost
> +      python3.pythonOnBuildForHost
>        swig
>        unzip
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      DarwinTools
> +      # DarwinTools

```suggestion
```
