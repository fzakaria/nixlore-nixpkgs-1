From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Sun, 15 Dec 2024 01:42:18 +0000
Message-ID: <364325.rc1885453385@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1885428410@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1885428410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1885453385
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -1,33 +1,46 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "sandreas";
> -    repo = pname;
> +    repo = "tone";
>      rev = "v${version}";
> -    sha256 = "sha256-HhXyOPoDtraT7ef0kpE7SCQbvGFLrTddzS6Kdu0LxW4=";
> +    hash = "sha256-fe0fcX617vsRdu42FEan181Zh5Todt9FLtOuD+C7yqA=";

Yeah, I think that's what happened. Should be good now.
