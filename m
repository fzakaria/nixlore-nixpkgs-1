From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Sun, 29 Sep 2024 17:38:55 +0000
Message-ID: <342633.rc1780095289@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1765560825@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1765560825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1780095289
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -517,4 +517,37 @@ rec {
>      '') {};
>    };
>  
> +  xml = {}: json {} // {

Or `formats.xml.fromBadgerfish`.
`formats.badgerFishToXml` also works. We don't have nesting yet, actually.

Maybe @infinisil has an opinion, as he's started this library.
Otherwise, current name will do.
