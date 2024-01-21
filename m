From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Sun, 21 Jan 2024 15:57:12 +0000
Message-ID: <278373.rc1460961940@nixpkgs.nixlore.dev>
In-Reply-To: <278373.rc1460957862@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.rc1460957862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1460961940
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19969,6 +19969,8 @@ with self; {
>      };
>    };
>  
> +  ParseWin32Registry = callPackage ../development/perl-modules/ParseWin32Registry { };

@stigtsp if I do the asked change in `perl-packages.nix` as you suggested, should I remove the file `pkgs/development/perl-modules/ParseWin32Registry/default.nix` since their content will be very similar ?
