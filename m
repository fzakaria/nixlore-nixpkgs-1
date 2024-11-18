From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotemplate: 3.9.2 -> 3.10.1
Date: Mon, 18 Nov 2024 20:41:49 +0000
Message-ID: <356248.rc1847249324@nixpkgs.nixlore.dev>
In-Reply-To: <356248.rc1847001811@nixpkgs.nixlore.dev>
References: <356248@nixpkgs.nixlore.dev> <356248.rc1847001811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356248#discussion_r1847249324
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotemplate/package.nix b/pkgs/by-name/go/gotemplate/package.nix
> @@ -2,16 +2,16 @@
> [...]
>  buildGo123Module rec {
>    pname = "gotemplate";
> -  version = "3.9.2";
> +  version = "3.10.1";
>  
>    src = fetchFromGitHub {
>      owner = "coveooss";
>      repo = pname;

Thanks for the review @GaetanLepage.

I fail to see how that may be of any consequence, but I'll apply your suggested change, rebase and force-push (then I'll ask you to kindly review again).

Please don't take this the wrong way, but I'd like to suggest that in the future you provide at least some bit of motivation when asking people to modify their contributions or, in general, put in extra work.
