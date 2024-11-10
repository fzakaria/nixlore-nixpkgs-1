From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sun, 10 Nov 2024 01:06:16 +0000
Message-ID: <351790.rc1835556403@nixpkgs.nixlore.dev>
In-Reply-To: <351790.rc1835440318@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.rc1835440318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1835556403
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -381,16 +381,16 @@ rec {
>        shortVersion = [ "devnag" "diadia" "pmxchords" "ptex2pdf" "simpdftex" "ttf2afm" ];
>        # (1) binaries requiring --help or -h
>        help = [ "arlatex" "bundledoc" "cachepic" "checklistings" "dvipos" "extractres" "fig4latex" "fragmaster"
> -        "kpsewhere" "latex-git-log" "ltxfileinfo" "mendex" "perltex" "pn2pdf" "psbook" "psnup" "psresize" "purifyeps"
> +        "kpsewhere" "latex-git-log" "ltxfileinfo" "mendex" "pdflatexpicscale" "perltex" "pn2pdf" "psbook" "psnup" "psresize" "purifyeps"
>          "simpdftex" "tex2xindy" "texluac" "texluajitc" "upmendex" "urlbst" "yplan" ];
> -      shortHelp = [ "adhocfilelist" "authorindex" "bbl2bib" "bibdoiadd" "bibmradd" "biburl2doi" "bibzbladd" "ctanupload"
> +      shortHelp = [ "adhocfilelist" "authorindex" "bbl2bib" "bibdoiadd" "bibmradd" "biburl2doi" "bibzbladd" "bookshelf-mkfontsel" "ctanupload"

Did you test that? IIRC when I tried that, it would not work (no such option, or something). If command runs without the arguments and correctly checks for its dependency `luaotfload-tool` that's a better test, right?
