From: "akegalj" <akegalj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.AppSqitch: 1.4.0 -> 1.4.1
Date: Sat, 26 Oct 2024 19:37:33 +0000
Message-ID: <351171.rc1817917807@nixpkgs.nixlore.dev>
In-Reply-To: <351171.rc1817889173@nixpkgs.nixlore.dev>
References: <351171@nixpkgs.nixlore.dev> <351171.rc1817889173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351171#discussion_r1817917807
X-GitHub-Login: akegalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -25039,6 +25053,20 @@ with self; {
> [...]
> +    };
> +    propagatedBuildInputs = [ ReturnMultiLevel ];
> +    meta = {
> +      description = "Test whether code exits without terminating testing";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +    };
> +  };
> +

I have rearanged the commits in git so they appear in a correct order based on dependencies:
```
[akegalj@x220:~/projects/nixpkgs]$ git log --pretty=format:%s HEAD^~2..HEAD
perlPackages.AppSqitch: 1.4.0 -> 1.4.1
perlPackages.TestExit: init at 0.11
perlPackages.ReturnMultiLevel: init at 0.08
```
