From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elisp-ffi: clean
Date: Wed, 17 Jul 2024 15:32:18 +0000
Message-ID: <327942.rc1681267012@nixpkgs.nixlore.dev>
In-Reply-To: <327942.patch.d4dca99880ec@nixpkgs.nixlore.dev>
References: <327942@nixpkgs.nixlore.dev> <327942.patch.d4dca99880ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327942#discussion_r1681267012
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
> @@ -1,23 +1,19 @@
> [...]
> +  version = "1.0.0-unstable-2017-05-18";
>  
>    src = fetchFromGitHub {
>      owner = "skeeto";
>      repo = "elisp-ffi";
> -    inherit rev;
> +    rev = "da37c516a0e59bdce63fb2dc006a231dee62a1d9";
>      sha256 = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";

```suggestion
    hash = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";
```
