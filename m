From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Sun, 21 Jan 2024 15:53:40 +0000
Message-ID: <278373.rc1460959826@nixpkgs.nixlore.dev>
In-Reply-To: <278373.rc1460957862@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.rc1460957862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1460959826
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19969,6 +19969,8 @@ with self; {
>      };
>    };
>  
> +  ParseWin32Registry = callPackage ../development/perl-modules/ParseWin32Registry { };

Also, 
- The commit message `perl.pkgs.ParseWin32Registry: init at 1.1` should be `perlPackages.ParseWin32Registry: init at 1.1`
- The body of the commit messages contain multiple lines like "Update perl-packages.nix" and "Update package.nix" that are not relevant, please reword these.
- `perl` is not a required to be defined as a buildInput when using `buildPerlPackage`
