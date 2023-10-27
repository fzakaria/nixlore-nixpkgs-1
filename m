From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Fri, 27 Oct 2023 09:43:02 +0000
Message-ID: <263744.rc1374329231@nixpkgs.nixlore.dev>
In-Reply-To: <263744.patch.424b0cefa44c@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.patch.424b0cefa44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1374329231
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -121,22 +121,29 @@ in
> [...]
> +        conditional on the first version of NixOS you've installed (encoded in `stateVersion`), instead of
> +        simply always using the latest one.
> +
> +        Note that this generally only affects applications that can't upgrade their data automatically -
> +        applications and services supporting automatic migrations will remain on latest versions when
> +        you upgrade.
> +
> +        Most users should **never** change this value after the initial install, for any reason.

```suggestion
        Most users should **never** change this value after the initial install, for any reason. Not even when upgrading to a new NixOS release.
```
Same reasoning as above.
