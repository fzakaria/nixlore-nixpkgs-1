From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add note on which variables are effective for `runCommand`
Date: Mon, 08 Jan 2024 11:06:37 +0000
Message-ID: <267294.rc1444459003@nixpkgs.nixlore.dev>
In-Reply-To: <267294.patch.25c0077a3120@nixpkgs.nixlore.dev>
References: <267294@nixpkgs.nixlore.dev> <267294.patch.25c0077a3120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267294#discussion_r1444459003
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -9,31 +9,35 @@ in
> [...]
>  rec {
>  
> -  /* Run the shell command `buildCommand' to produce a store path named
> -   `name'.  The attributes in `env' are added to the environment
> -   prior to running the command. By default `runCommand` runs in a
> -   stdenv with no compiler environment. `runCommandCC` uses the default
> -   stdenv, `pkgs.stdenv`.
> +  /* Run the shell command `buildCommand' to produce a store path named `name'.

5 spaces of indentation is editor-unfriendly.

```suggestion
  /*
    Run the shell command `buildCommand' to produce a store path named `name'.
```
