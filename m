From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pappl: update; modernize; format; move to by-name
Date: Sat, 19 Oct 2024 14:42:49 +0000
Message-ID: <348908.rc1807368281@nixpkgs.nixlore.dev>
In-Reply-To: <348908.rc1807175171@nixpkgs.nixlore.dev>
References: <348908@nixpkgs.nixlore.dev> <348908.rc1807175171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348908#discussion_r1807368281
X-GitHub-Login: pbsds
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

in the future it's easier if you start with the reformat commit
