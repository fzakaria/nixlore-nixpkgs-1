From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sat, 09 Nov 2024 16:40:35 +0000
Message-ID: <354543.rc1835446485@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835446485
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -711,6 +711,12 @@
>  - `python3Packages.nose` has been removed, as it has been deprecated and unmaintained for almost a decade and does not work on Python 3.12.
>    Please switch to `pytest` or another test runner/framework.
> 
> +- `nerdfonts` has been separated into individual font packages under the namespace `nerd-fonts`.
> +  The directories for font files have changed from `$out/share/fonts/{opentype,truetype}/NerdFonts`
> +  to `$out/share/fonts/{opentype,truetype}/<fontDirName>`, where `<fontDirName>` can be found in
> +  the upstream [`fonts.json`](https://github.com/ryanoasis/nerd-fonts/blob/master/bin/scripts/lib/fonts.json)

Hmm maybe mention https://www.nerdfonts.com/font-downloads instead? It is much easier to view that list v.s reading a JSON file...
