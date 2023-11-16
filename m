From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: consistent phases header
Date: Thu, 16 Nov 2023 16:19:38 +0000
Message-ID: <267647.rc1395989762@nixpkgs.nixlore.dev>
In-Reply-To: <267647.rc1395646145@nixpkgs.nixlore.dev>
References: <267647@nixpkgs.nixlore.dev> <267647.rc1395646145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267647#discussion_r1395989762
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1495,17 +1495,7 @@ distPhase() {
> [...]
> -        buildPhase) echo "building";;
> -        checkPhase) echo "running tests";;
> -        installPhase) echo "installing";;
> -        fixupPhase) echo "post-installation fixup";;
> -        installCheckPhase) echo "running install tests";;
> -        *) echo "$phase";;
> -    esac
> +    echo "started phase $phase"

Done. Thanks for feedback. Is it now good to be merged ?
