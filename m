From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghciwatch: init at 0.5.10
Date: Thu, 02 May 2024 00:17:00 +0000
Message-ID: <308276.rc1586941032@nixpkgs.nixlore.dev>
In-Reply-To: <308276.rc1586926093@nixpkgs.nixlore.dev>
References: <308276@nixpkgs.nixlore.dev> <308276.rc1586926093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308276#discussion_r1586941032
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Ghci-based file watching recompiler for Haskell development";
> +    homepage = "https://github.com/MercuryTechnologies/ghciwatch";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mangoiv _9999years ];
> +    mainProgram = "ghciwatch";
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

Did you mean "i am fairly sure this does not go in `passthru`"? Anyways I copied it from another package of mine, where it does work:

https://github.com/NixOS/nixpkgs/blob/8937b370727c9f8030a66449ab3ad0f9b5309069/pkgs/by-name/gi/git-upstream/package.nix#L30

```
$ rg -F passthru.updateScript | wc -l
1096
```
