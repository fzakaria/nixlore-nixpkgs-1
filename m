From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alock: unstable-2017-07-20 -> 2.5.1, add update script
Date: Fri, 26 Apr 2024 10:29:56 +0000
Message-ID: <306923.rc1580837701@nixpkgs.nixlore.dev>
In-Reply-To: <306923.rc1580727230@nixpkgs.nixlore.dev>
References: <306923@nixpkgs.nixlore.dev> <306923.rc1580727230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306923#discussion_r1580837701
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/alock/default.nix b/pkgs/misc/screensavers/alock/default.nix
> @@ -1,15 +1,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Arkq";
>      repo = "alock";
> -    rev = "2035e1d4a2293432f5503e82d10f899232eb0f38";
> -    sha256 = "sha256-Rm00ytSfEv5Wljz4f/4bbyrK3sCV/oRUwz4DKx0pya8=";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-xfPhsXZrTlEqea75SvacDfjM9o21MTudrqfNN9xtdcg=";

updated
