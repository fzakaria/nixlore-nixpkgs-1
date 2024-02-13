From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.0.0 -> 18.0.1
Date: Tue, 13 Feb 2024 09:55:12 +0000
Message-ID: <288377.rc1487514148@nixpkgs.nixlore.dev>
In-Reply-To: <288377.patch.d471567b5cd8@nixpkgs.nixlore.dev>
References: <288377@nixpkgs.nixlore.dev> <288377.patch.d471567b5cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288377#discussion_r1487514148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -11,29 +11,20 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-2nBaGoaTd1TGm8aZnrNA66HkW7+OrD6gOmj+uSFz020=";
> +    hash = "sha256-fuVSn1vhKn2+Tw5f6zBYHFW3QSL4eisZ6d5pxsj5hh4=";
>    };
>  
> -  patches = [
> -    # https://github.com/atuinsh/atuin/pull/1694
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
