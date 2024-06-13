From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new switch-to-configuration-ng: Failed to run user activation...
Date: Thu, 13 Jun 2024 21:20:04 +0000
Message-ID: <319529.c2166814457@nixpkgs.nixlore.dev>
In-Reply-To: <319529@nixpkgs.nixlore.dev>
References: <319529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319529#issuecomment-2166814457
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall.  The currently released image is still 23.11, and the first thing I did was to nixos-rebuild my flake onto it with username and upgrade it to unstable.  without reading how to do the name change.  This was several weeks ago probably before the *ng switcher was added?

I didn't get around to digging into this specifically until today.

everything on the wsl machine seems ok.  I tend to think this is just my problem as I don't see any related issues in the nixos-wsl issue tracker.   

I would try to re-deploy from the 23.11 image and do the upgrade again and properly change the username to test, but I'm currently situated with a very slow internet connection for a bit.
