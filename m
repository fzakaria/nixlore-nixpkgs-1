From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hunspellDict.tr_TR: init at 1.1.1
Date: Fri, 24 May 2024 15:27:45 +0000
Message-ID: <311416.rc1613655793@nixpkgs.nixlore.dev>
In-Reply-To: <311416.rc1605675403@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev> <311416.rc1605675403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416#discussion_r1613655793
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -967,4 +967,31 @@ rec {
> [...]
>      };
>    };
> +
> +    /*
> +  Turkish
> +  */
> +  tr_TR = tr_tr;
> +  tr_tr = mkDict rec {

Some of the other packages where written this way. I mainly based it on the NL language support. But it should not matter, your version should work too.
