From: "adamtrain" <adamtrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litterbox: init at 1.9
Date: Fri, 10 Nov 2023 20:50:21 +0000
Message-ID: <266526.rc1389900907@nixpkgs.nixlore.dev>
In-Reply-To: <266526.rc1389737314@nixpkgs.nixlore.dev>
References: <266526@nixpkgs.nixlore.dev> <266526.rc1389737314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266526#discussion_r1389900907
X-GitHub-Login: adamtrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33413,6 +33413,8 @@ with pkgs;
>  
>    linuxsampler = callPackage ../applications/audio/linuxsampler { };
>  
> +  litterbox = callPackage ../applications/networking/irc/litterbox { };
> +

Ah, sorry about that. I got caught up in doing it a way symmetric with `pounce`. I have corrected this and re-tested to satisfaction.
