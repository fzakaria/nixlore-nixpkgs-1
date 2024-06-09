From: "jdobonb" <jdobonb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord withVencord override not working
Date: Sun, 09 Jun 2024 22:41:06 +0000
Message-ID: <318608.c2156821567@nixpkgs.nixlore.dev>
In-Reply-To: <318608@nixpkgs.nixlore.dev>
References: <318608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318608#issuecomment-2156821567
X-GitHub-Login: jdobonb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some sort of package that reports which nixpkgs channel was use to install it? Just to be sure is not an issue on my side, by the way `withOpenASAR` works just fine so overriding is not the problem by itself.

Edit:
I tried to install a package only available at unstable and it work so it seems that the issue is with the package.

I've also check if the commands that should run with the option activated worked https://github.com/NixOS/nixpkgs/blob/cd7ec2419a9a98e9119d64f5b0cbaa069e53c298/pkgs/applications/networking/instant-messengers/discord/darwin.nix#L28-L33 and after extracting the ASAR file it's just like a vanilla discord install, I've tested it before letting Discord update itself so it seems it isn't related.
