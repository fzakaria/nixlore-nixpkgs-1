From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x32edit,m32edit: 4.1 -> 4.3
Date: Tue, 27 May 2025 18:08:53 +0000
Message-ID: <368081.rc2109844697@nixpkgs.nixlore.dev>
In-Reply-To: <368081.patch.ee6a81c0b1c8@nixpkgs.nixlore.dev>
References: <368081@nixpkgs.nixlore.dev> <368081.patch.ee6a81c0b1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368081#discussion_r2109844697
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

How did this pass review?  @Korny666 @markuskowa
