From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 19 Mar 2025 23:04:02 +0000
Message-ID: <388463.rc2004446290@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1990188442@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1990188442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2004446290
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11306,6 +11306,8 @@ with pkgs;
>  
>    dodgy = with python3Packages; toPythonApplication dodgy;
>  
> +  dovecot_2_3 = callPackage ../by-name/do/dovecot/2_3.nix { };

sorry, completely missed this one earlier

ig having an explicit 2.4 is nice, but only if we're expecting a 2.5 to roll around soon-ish -- which we aren't.

though the fact that I can't think of a usecase doesn't mean that there isn't one, and we're talking about 4 lines in `all-packages.nix`...

if someone wants to jump in and make the call, be my guest -- I'm fine with it either way.
