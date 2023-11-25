From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llpp: 41 -> 42
Date: Sat, 25 Nov 2023 00:39:04 +0000
Message-ID: <267999.rc1404694604@nixpkgs.nixlore.dev>
In-Reply-To: <267999.rc1398032300@nixpkgs.nixlore.dev>
References: <267999@nixpkgs.nixlore.dev> <267999.rc1398032300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267999#discussion_r1404694604
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/llpp/default.nix b/pkgs/applications/misc/llpp/default.nix
> @@ -59,7 +53,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://repo.or.cz/w/llpp.git";
>      description = "A MuPDF based PDF pager written in OCaml";
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;
>      maintainers = with maintainers; [ pSub ];
>      license = licenses.gpl3;

Hi, sorry for the delay. I created https://github.com/NixOS/nixpkgs/pull/269757 addressing your suggestions. Thanks!
