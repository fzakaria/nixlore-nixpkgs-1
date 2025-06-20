From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunasvg: 3.2.1 -> 3.3.0
Date: Fri, 20 Jun 2025 00:24:28 +0000
Message-ID: <408020.rc2157816417@nixpkgs.nixlore.dev>
In-Reply-To: <408020.patch.62ccedfe0c6a@nixpkgs.nixlore.dev>
References: <408020@nixpkgs.nixlore.dev> <408020.patch.62ccedfe0c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408020#discussion_r2157816417
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
> @@ -24,14 +24,14 @@ stdenv.mkDerivation (finalAttrs: {
>      plutovg
>    ];
>  
> -  patches = [
> -    # https://github.com/sammycage/lunasvg/pull/219
> -    # can be removed when the PR 219 and a new release is created
> -    ./use_system_plutovg.patch

please remove the file as well
