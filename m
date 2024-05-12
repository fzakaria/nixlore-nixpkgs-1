From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Sun, 12 May 2024 23:38:55 +0000
Message-ID: <310507.rc1597741401@nixpkgs.nixlore.dev>
In-Reply-To: <310507.rc1596520714@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev> <310507.rc1596520714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#discussion_r1597741401
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
> @@ -14,13 +14,13 @@ stdenv.mkDerivation {
>      hash = "sha256-fcW2fEsCFliRnMFnboR0jchzVIlCYbr2AE6AS06cb6o=";
>    };
>  
> -  ## Remove binaries committed into upstream repo
> +  ## Remove binaries and object files
> +  ## committed into upstream repo

Thank you, I have amended the comments, hopefully they are clearer now.
