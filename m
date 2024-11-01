From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: 5.11.0 -> 5.11.2
Date: Fri, 01 Nov 2024 10:56:45 +0000
Message-ID: <349490.rc1825698096@nixpkgs.nixlore.dev>
In-Reply-To: <349490.r2409877278@nixpkgs.nixlore.dev>
References: <349490@nixpkgs.nixlore.dev> <349490.r2409877278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349490#discussion_r1825698096
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -3,23 +3,15 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    owner = "inverse-inc";
> +    owner = "Alinto";
>      repo = pname;
>      rev = "SOPE-${version}";
> -    hash = "sha256-JZh8sC/w2MRy3UyWYGMvU47XtWKGnLuUlCsVyyxd7zg=";
> +     hash = "sha256-6vec2ZgpK5jcKr3c2SLn6fLAun56MDjupWtR6dMdjag=";

Suggestion(non-blocking): remove the space from hash
