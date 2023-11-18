From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.7.0 -> 0.8.0
Date: Sat, 18 Nov 2023 08:32:20 +0000
Message-ID: <267874.c1817445014@nixpkgs.nixlore.dev>
In-Reply-To: <267874@nixpkgs.nixlore.dev>
References: <267874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267874#issuecomment-1817445014
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ran the nixpkgs-review and both results work.
> 
> 🎉
> 
> > However I noticed that the icons in the toolbar are missing for me (this is also true of 0.7.0). I just don't use the toolbar all that often so I didn't notice earlier. Not a blocker here since this is not a new issue apparently.
> 
> Stupid question, but do you have it turned off? Mine was disabled in settings. Either I switched it off and forgot about it, or it did it itself.

I do have it enabled. When I disable it it works as expected. When I enable systray it shows up as empty space (i.e. occupied, clicks work, but no icon visible) . I wonder if this is because the new version I installed it using nix-env (instead of system-wide flake). I'd need to test this theory in a bit.
