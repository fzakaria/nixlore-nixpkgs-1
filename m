From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x32edit,m32edit: 4.1 -> 4.3
Date: Fri, 30 May 2025 10:00:30 +0000
Message-ID: <368081.rc2115564895@nixpkgs.nixlore.dev>
In-Reply-To: <368081.rc2109844697@nixpkgs.nixlore.dev>
References: <368081@nixpkgs.nixlore.dev> <368081.rc2109844697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368081#discussion_r2115564895
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -744,6 +744,7 @@ rec {
>  
>        perl -w ${deb/deb-closure.pl} \
>          ./Packages ${urlPrefix} ${toString packages} > $out
> +      nixfmt $out

why was this added in the PR? The PR title does not say why, neither does the commit of that change.

After all, it broke downstream!
