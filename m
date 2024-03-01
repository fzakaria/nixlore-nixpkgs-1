From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Fri, 01 Mar 2024 22:21:53 +0000
Message-ID: <287852.rc1509633328@nixpkgs.nixlore.dev>
In-Reply-To: <287852.r1912177277@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.r1912177277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r1509633328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -359,3 +359,7 @@ nixos/tests/zfs.nix                       @raitobezarius
>  nixos/modules/services/continuous-integration/buildbot @Mic92 @zowoq
>  nixos/tests/buildbot.nix                               @Mic92 @zowoq
>  pkgs/development/tools/continuous-integration/buildbot @Mic92 @zowoq
> +
> +# Factor
> +/pkgs/development/compilers/factor-lang    @spacefrogg
> +/doc/language-frameworks/factor.section.md @spacefrogg

which means we kinda should revert this
