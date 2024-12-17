From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yesplaymusic: drop
Date: Tue, 17 Dec 2024 00:12:35 +0000
Message-ID: <364839.rc1887731843@nixpkgs.nixlore.dev>
In-Reply-To: <364839.patch.1a2c1a2f1a70@nixpkgs.nixlore.dev>
References: <364839@nixpkgs.nixlore.dev> <364839.patch.1a2c1a2f1a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364839#discussion_r1887731843
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1422,6 +1422,7 @@ mapAliases {
>    ### Y ###
>  
>    yacc = throw "'yacc' has been renamed to/replaced by 'bison'"; # Converted to throw 2024-10-17
> +  yesplaymusic = throw "YesPlayMusic has been removed as it was broken, unmaintained, and used deprecated Node and Electron versions"; # Added 2024-12-13

```suggestion
  yesplaymusic = throw "YesPlayMusic has been removed as it was broken, unmaintained in Nixpkgs, and used deprecated Node and Electron versions"; # Added 2024-12-13
```
We should specify "in Nixpkgs" here as this can be read as upstream no longer being maintained -- which they [seem to be ](https://github.com/qier222/YesPlayMusic/commit/022009b140df0897386be7c63b3c8014433cf954), but correct me if I'm wrong
