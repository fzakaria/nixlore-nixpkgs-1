From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mutmut: 2.2.0 -> 3.2.0
Date: Mon, 11 Nov 2024 00:52:49 +0000
Message-ID: <350120.rc1835838753@nixpkgs.nixlore.dev>
In-Reply-To: <350120.rc1835830316@nixpkgs.nixlore.dev>
References: <350120@nixpkgs.nixlore.dev> <350120.rc1835830316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350120#discussion_r1835838753
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
> @@ -1,39 +1,47 @@
> [...]
> -  disabled = pythonOlder "3.7";
> +  disabled = python3Packages.pythonOlder "3.7";
>  
>    doCheck = false;
>  
> -  propagatedBuildInputs = [ click glob2 parso pony junit-xml ];
> -
> -  passthru.tests.version = testers.testVersion { package = self; };

Oh okay, I thought you removed it only because you don't do the self definition anymore
