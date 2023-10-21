From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rt: 5.0.3 -> 5.0.5
Date: Sat, 21 Oct 2023 15:14:39 +0000
Message-ID: <262283.rc1367745394@nixpkgs.nixlore.dev>
In-Reply-To: <262283.rc1367137829@nixpkgs.nixlore.dev>
References: <262283@nixpkgs.nixlore.dev> <262283.rc1367137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262283#discussion_r1367745394
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6257,12 +6257,12 @@ with self; {
> [...]
> -      url = "mirror://cpan/authors/id/A/AL/ALEXMV/Date-Extract-0.06.tar.gz";
> -      hash = "sha256-vHZY1cUMNSXsDvy1Ujal3i1dT8BvwUf6OSnI8JU82is=";
> +      url = "mirror://cpan/authors/id/E/ET/ETHER/Date-Extract-0.07.tar.gz";
> +      hash = "sha256-+geIBK3k7uwd4UcuDguwR65i5MjU1QIHAbnlBXfFuPQ=";
>      };
> -    buildInputs = [ TestMockTime ];
> +    buildInputs = [ TestMockTime TestMockTimeHiRes ];
>      propagatedBuildInputs = [ DateTimeFormatNatural ];

@dasJ Added a PR to this PR here: https://github.com/helsinki-systems/nixpkgs/pull/3
