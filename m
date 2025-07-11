From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.2.p37 -> 5.3p0
Date: Fri, 11 Jul 2025 04:06:32 +0000
Message-ID: <422619.rc2199503288@nixpkgs.nixlore.dev>
In-Reply-To: <422619.rc2199115539@nixpkgs.nixlore.dev>
References: <422619@nixpkgs.nixlore.dev> <422619.rc2199115539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422619#discussion_r2199503288
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9344,11 +9344,9 @@ with pkgs;
>      }
>    );
>  
> -  readline = readline82;
> -
>    readline70 = callPackage ../development/libraries/readline/7.0.nix { };
>  
> -  readline82 = callPackage ../development/libraries/readline/8.2.nix { };

IMHO it's obvious with versioned attrs that the specific version was removed. I've never added one in the past. This is only useful when whole packages are removed.

Is this written down somewhere? We should change that in that case.
