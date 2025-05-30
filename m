From: "Korny666" <Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x32edit,m32edit: 4.1 -> 4.3
Date: Fri, 30 May 2025 08:33:22 +0000
Message-ID: <368081.rc2115406276@nixpkgs.nixlore.dev>
In-Reply-To: <368081.rc2109844697@nixpkgs.nixlore.dev>
References: <368081@nixpkgs.nixlore.dev> <368081.rc2109844697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368081#discussion_r2115406276
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -744,6 +744,7 @@ rec {
>  
>        perl -w ${deb/deb-closure.pl} \
>          ./Packages ${urlPrefix} ${toString packages} > $out
> +      nixfmt $out

Can you explain a bit further what you are trying to point out?
I am a bit confused 🫠
