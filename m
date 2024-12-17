From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yesplaymusic: drop
Date: Tue, 17 Dec 2024 00:20:52 +0000
Message-ID: <364839.rc1887736771@nixpkgs.nixlore.dev>
In-Reply-To: <364839.rc1887731843@nixpkgs.nixlore.dev>
References: <364839@nixpkgs.nixlore.dev> <364839.rc1887731843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364839#discussion_r1887736771
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1422,6 +1422,7 @@ mapAliases {
>    ### Y ###
>  
>    yacc = throw "'yacc' has been renamed to/replaced by 'bison'"; # Converted to throw 2024-10-17
> +  yesplaymusic = throw "YesPlayMusic has been removed as it was broken, unmaintained, and used deprecated Node and Electron versions"; # Added 2024-12-13

Well, it actually doesn't work anymore (there's nearly 600 open issues without any response), and I think the version of the CloudMusic API it's using stopped working entirely some time ago, since the *web* version is down as well...
