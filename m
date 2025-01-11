From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: pull CheckFunc fix from upstream
Date: Sat, 11 Jan 2025 08:23:14 +0000
Message-ID: <371161.rc1911929786@nixpkgs.nixlore.dev>
In-Reply-To: <371161.patch.df91541ff8dc@nixpkgs.nixlore.dev>
References: <371161@nixpkgs.nixlore.dev> <371161.patch.df91541ff8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371161#discussion_r1911929786
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -36,6 +37,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      # pass through NIX_* environment variables to scons.
>      ./scons-nix-env.patch
> +    # fix #664

```suggestion
    # fix https://github.com/sahib/rmlint/issues/664
```

Comment `#664` alone doesn't provide enough context to understand what it means.
