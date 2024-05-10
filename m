From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Another batch of release not edits
Date: Fri, 10 May 2024 10:06:09 +0000
Message-ID: <310538.rc1596557123@nixpkgs.nixlore.dev>
In-Reply-To: <310538.patch.37ce98b4a288@nixpkgs.nixlore.dev>
References: <310538@nixpkgs.nixlore.dev> <310538.patch.37ce98b4a288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310538#discussion_r1596557123
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -568,7 +568,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>    The `nimPackages` and `nim2Packages` sets have been removed.
>    See https://nixos.org/manual/nixpkgs/unstable#nim for more information.
>  
> -- [TODO: reword to place an attribute at the front] Programs written in [D](https://dlang.org/) using the `dub` build system and package manager can now be built using `buildDubPackage` utilizing lockfiles provided by the new `dub-to-nix` helper program.
> +- `buildDubPackage` can now be used to build Programs written in [D](https://dlang.org/) using the `dub` build
> +  system and package manager and utilizing lockfiles provided by the new `dub-to-nix` helper program.

```suggestion
- `buildDubPackage` can now be used to build Programs written in [D](https://dlang.org/) using the `dub` build system and package manager.
```

I think there's no need to describe how lock files are created here, it is [in the manual](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dlang.section.md#lockfiles-dub-lockfiles),
