From: "Green-D-683" <Green-D-683@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sqlalchemy-migrate
Date: Mon, 20 May 2024 22:42:52 +0000
Message-ID: <296480.c2121337631@nixpkgs.nixlore.dev>
In-Reply-To: <296480@nixpkgs.nixlore.dev>
References: <296480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296480#issuecomment-2121337631
X-GitHub-Login: Green-D-683
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you construct the overlay that downgrades sqlalchemy? Did you properly overwrite src?

I can't remember exactly, I was able to get it to build using .override, but I think I was having trouble getting any overlay to actually apply to my nix flake. I'm in exam season at Uni at the moment, so it's probably not something I'll be able to take a decent look at again until summer. There might be something in my NixOS-Config repo to give you an idea what I was doing. No guarantees though, it's a bit of a mess, and cleaning it up is also a summer job at this point.
