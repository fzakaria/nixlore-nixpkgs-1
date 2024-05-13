From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlmc: init at 1.0.0
Date: Mon, 13 May 2024 10:10:06 +0000
Message-ID: <311088.rc1598222207@nixpkgs.nixlore.dev>
In-Reply-To: <311088.rc1597746431@nixpkgs.nixlore.dev>
References: <311088@nixpkgs.nixlore.dev> <311088.rc1597746431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311088#discussion_r1598222207
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlmc/package.nix b/pkgs/by-name/sq/sqlmc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    multidict
> +    pyfiglet
> +    soupsieve
> +    tabulate
> +    yarl
> +  ];
> +
> +  pythonImportsCheck = [ "sqlmc" ];

There are no consumers of the module currently present in Nixpkgs and upstream is advertising it as a tool. 

If that change we can move it to `python3Packages`.
