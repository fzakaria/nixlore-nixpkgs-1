From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: ALVR 20.6.1 -> 20.8.1
Date: Sun, 07 Jul 2024 09:18:57 +0000
Message-ID: <305232.c2212382580@nixpkgs.nixlore.dev>
In-Reply-To: <305232@nixpkgs.nixlore.dev>
References: <305232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305232#issuecomment-2212382580
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ALVR removed the appimage format in version 20.7.1 and above so it will need to be built from source. I've tried to do this and have not been successful but I'll give it another shot.
> 
> I have been having a go at this today via an overlay on my nix-configs: https://github.com/alisonjenkins/nix-config/tree/alvr-overlay
> 
> I am currently stuck as I cannot seem to get it to find the ffmpeg includes directory.
> 
> I am hoping to get this working as an overlay and then submit a PR to get it working as a proper Nix package.

So I changed tack to just trying to get the project to compile on NixOS. It appears that the ALVR dev is using cargo xtask to vendor and patch several dependencies including ffmpeg and x264 so I have been trying to get those to compile but am still having issues with getting those dependencies to compile due to missing dependencies of the dependencies.
