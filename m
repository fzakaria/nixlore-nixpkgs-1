From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pappl: update; modernize; format; move to by-name
Date: Sat, 19 Oct 2024 09:28:56 +0000
Message-ID: <348908.rc1807258960@nixpkgs.nixlore.dev>
In-Reply-To: <348908.rc1807175171@nixpkgs.nixlore.dev>
References: <348908@nixpkgs.nixlore.dev> <348908.rc1807175171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348908#discussion_r1807258960
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pappl/package.nix b/pkgs/by-name/pa/pappl/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pappl";
> +  version = "1.4.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "michaelrsweet";
> +    repo = "pappl";
> +    rev = "refs/tagsv${version}";

Whoops.
