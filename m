From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Wed, 18 Sep 2024 19:01:14 +0000
Message-ID: <342633.rc1765560825@nixpkgs.nixlore.dev>
In-Reply-To: <342633.patch.a468405d67ff@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.patch.a468405d67ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1765560825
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

Is this format suitable for markup-like XML, such as XHTML? Based on the examples here and [there](https://omz-software.com/pythonista/docs/ios/xmltodict.html), that seems to be an unsolved problem.

I doubt that this is the only and best Nix representation of XML, so I'd prefer a more specific name, like `xmltodict`.
