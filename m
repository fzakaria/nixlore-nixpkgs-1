From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] musescore: 4.4.1 -> 4.4.3
Date: Mon, 04 Nov 2024 21:48:20 +0000
Message-ID: <353370.rc1828433597@nixpkgs.nixlore.dev>
In-Reply-To: <353370.rc1828240837@nixpkgs.nixlore.dev>
References: <353370@nixpkgs.nixlore.dev> <353370.rc1828240837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353370#discussion_r1828433597
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -49,22 +49,14 @@ let
> [...]
> +  version = "4.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "musescore";
>      repo = "MuseScore";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-eLtpLgXSc8L5y1Mg3s1wrxr09+/vBxNqJEtl9IoKYSM=";
> +    sha256 = "sha256-bHpPhav9JBPkwJA9o+IFHRWbvxWnGkD1wHBHS4XJ/YE=";

I won't waste time on that after finally CI is green. This is a release branch that will be deprecated soon.
