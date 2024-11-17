From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: 2.60.2 -> 2.61.0
Date: Sun, 17 Nov 2024 04:15:37 +0000
Message-ID: <356622.c2480918836@nixpkgs.nixlore.dev>
In-Reply-To: <356622@nixpkgs.nixlore.dev>
References: <356622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356622#issuecomment-2480918836
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im getting the following error when trying to build it. It also eats like a solid 12GB of RAM, not sure if that's expected.
> 
> `error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wrapGAppsHook" at /home/aki/.cache/nixpkgs-review/pr-356622-2/nixpkgs/pkgs/by-name/py/pyfa/package.nix:7, did you mean "wrapGAppsHook3" or "wrapGAppsHook4"?'`

i'm not sure if I understand why in my local env I was able to build with wrapGAppsHook only, but will take a look at this later. 

I just switched to version 4, but I wonder if would be better to validate the local version available and decide which to use - what is your take?.

in regards to memory, I'm all ear on how to optimize this, the pyinstaller method is taken from [pyfa wiki](https://github.com/pyfa-org/Pyfa/wiki/Developers:-Creating-Executable-Builds-for-Pyfa)
