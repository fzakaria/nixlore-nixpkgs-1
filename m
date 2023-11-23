From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Thu, 23 Nov 2023 13:49:29 +0000
Message-ID: <266456.rc1403414492@nixpkgs.nixlore.dev>
In-Reply-To: <266456.rc1403348271@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev> <266456.rc1403348271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#discussion_r1403414492
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare/default.nix b/pkgs/development/compilers/hare/hare/default.nix
> @@ -4,23 +4,23 @@
> [...]
> +  #, qbe # We use harec's override of qbe until 1.2 is released
>  , scdoc
> -, substituteAll
>  }:
>  
>  let
>    inherit (harePackages) harec;
> +  qbe = harec.qbeUnstable;

Done --- do note that the file was changed from `pkgs/development/compilers/hare/hare/default.nix` to `pkgs/development/compilers/hare/default.nix`, as per the explanation in the updated description of this PR
