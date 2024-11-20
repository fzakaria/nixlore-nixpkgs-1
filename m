From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.120.1 -> 1.121.0
Date: Wed, 20 Nov 2024 22:51:42 +0000
Message-ID: <357683.c2489694764@nixpkgs.nixlore.dev>
In-Reply-To: <357683@nixpkgs.nixlore.dev>
References: <357683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357683#issuecomment-2489694764
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not use your 1.120.2
Apart from running the update.sh, I removed --replace-fail for the fastapi substituteInPlace.
You have dealt with that.

For all the 120 versions until this one, if I did not add the perl package back in, that you removed when adding exiftool, it would not build.  
I mentioned this in one of those PR's, and the later commit you made did not resolve it for me.  
I am not sure what changed regarding that, as I have otherwise not touched my nix config on this VM.
