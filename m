From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pappl: update; modernize; format; move to by-name
Date: Sat, 19 Oct 2024 09:50:16 +0000
Message-ID: <348908.rc1807274727@nixpkgs.nixlore.dev>
In-Reply-To: <348908.rc1807175171@nixpkgs.nixlore.dev>
References: <348908@nixpkgs.nixlore.dev> <348908.rc1807175171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348908#discussion_r1807274727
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

Fixed, thanks for catching that.

Though I had to squash it into the by-name commit, not very fond of that but it's the only way of *not* redoing the entire PR I think.
