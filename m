From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Fri, 10 May 2024 09:30:53 +0000
Message-ID: <310507.rc1596520714@nixpkgs.nixlore.dev>
In-Reply-To: <310507.patch.6b987b797186@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev> <310507.patch.6b987b797186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#discussion_r1596520714
X-GitHub-Login: Aleksanaa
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

You'd better putting "committed" in the last line to avoid ambiguity, Otherwise, others will think you are saying "I have submitted this fix to the upstream repository"
