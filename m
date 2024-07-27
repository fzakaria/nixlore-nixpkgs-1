From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: replace all chroot occurences with generic names
Date: Sat, 27 Jul 2024 19:14:42 +0000
Message-ID: <330478.rc1694005972@nixpkgs.nixlore.dev>
In-Reply-To: <330478.patch.cd11c4bba3b1@nixpkgs.nixlore.dev>
References: <330478@nixpkgs.nixlore.dev> <330478.patch.cd11c4bba3b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330478#discussion_r1694005972
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -51,7 +51,7 @@ let
>    # list of packages which are for x86 (only multiPkgs, only for x86_64 hosts)
>    multiPaths = multiPkgs pkgsi686Linux;
>  
> -  # base packages of the chroot
> +  # base packages of the bubblewrap

```suggestion
  # base packages of the fhsenv
```
