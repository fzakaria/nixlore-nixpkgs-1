From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfwbar 1.0_beta13 -> 1.0_beta14
Date: Fri, 14 Jun 2024 21:57:17 +0000
Message-ID: <319293.rc1640386903@nixpkgs.nixlore.dev>
In-Reply-To: <319293.rc1640381942@nixpkgs.nixlore.dev>
References: <319293@nixpkgs.nixlore.dev> <319293.rc1640381942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319293#discussion_r1640386903
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfwbar/package.nix b/pkgs/by-name/sf/sfwbar/package.nix
> @@ -1,28 +1,31 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "LBCrion";
> -    repo = pname;
> +    repo = "sfwbar";
>      rev = "v${version}";
> -    hash = "sha256-7oiuTEqdXDReKdakJX6+HRaSi1XovM+MkHFkaFZtq64=";
> +    hash = "sha256-4brP1SXaWq/L0D87rvlrWhLU1oFPSwNNxBSzRr4jsTM=";

Apparently it gives me `sha256-7oiuTEqdXDReKdakJX6+HRaSi1XovM+MkHFkaFZtq64=` as the correct hash. Dunno why before I got a different hash

EDIT: Applied changes
