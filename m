From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Wed, 06 Nov 2024 23:08:24 +0000
Message-ID: <342633.rc1831824142@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1765560825@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1765560825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1831824142
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -517,4 +517,37 @@ rec {
>      '') {};
>    };
>  
> +  xml = {}: json {} // {

i someone is looking for different kinds of formats here is a good list: https://wiki.open311.org/JSON_and_XML_Conversion/

But when searching for implementations on GitHub;  `xmltodict` is the most actively maintained and famous one.

So IMHO it make sense to have this as default, because it is the only thing that has "prevailed"
