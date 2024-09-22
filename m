From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 22:05:35 +0000
Message-ID: <308097.c2366984776@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366984776
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuNeder Hey sorry for the delay (was just eating dinner). I got ALVR and SteamVR working with your settings! 

🤔 Though I do wonder why it was suddenly breaking even though it wasn't crashing with the Vulkan hardware encoder in the previous version of ALVR.. I wonder once I renable cuda support that would make it no longer crash.

> That opencv issue broke my config too, but what I did was using nix why-depends to track what was depending on opencv (namely krita, obs, handbrake and monado) and temporarily transferring those stuff too a cudaless pkgs.
> You could also try the other way around, keeping most stuff cudaless and just adding cuda to what you need (unless you have a reason for wanting cuda on everything (except on the broken stuff) like I do).

How did you do this exactly? I want to do the same thing for my flake for the time being until that opencv issue gets fixed.
