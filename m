From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `mkPackageOptionMD` with `mkPackageOption`
Date: Fri, 01 Dec 2023 00:58:03 +0000
Message-ID: <271247.rc1411477373@nixpkgs.nixlore.dev>
In-Reply-To: <271247.r1758818349@nixpkgs.nixlore.dev>
References: <271247@nixpkgs.nixlore.dev> <271247.r1758818349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271247#discussion_r1411477373
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -31,6 +31,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>    The `nimPackages` and `nim2Packages` sets have been removed.
>    See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
>  
> +- `lib.options.mkPackageOptionMD` is now deprecated. It is an alias of
> +  `lib.options.mkPackageOption`, and any invocations should be changed
> +  to use it's non `MD` equivalent.
> +

I don't think it makes sense to deprecate something without a warning. I'd rather not have anything in the release notes for now.

```suggestion
```
