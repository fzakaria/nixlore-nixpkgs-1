From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Mon, 30 Sep 2024 11:22:25 +0000
Message-ID: <342633.rc1780927487@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1765560825@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1765560825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1780927487
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -517,4 +517,37 @@ rec {
>      '') {};
>    };
>  
> +  xml = {}: json {} // {

What about `formats.xml { format = "badgerfish" }` (probably the default value)? This seems to be the intent with having the attrset parameter.
