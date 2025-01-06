From: "fuma-afk" <fuma-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Mon, 06 Jan 2025 12:47:52 +0000
Message-ID: <366299.c2573044424@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2573044424
X-GitHub-Login: fuma-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same issue on my desktop with nvidia GPU (RTX 3070)
if i run it with gdb it starts without issue but, if normally executed it goes into Seg fault.
i'm on unstable channels.

On my framework laptop with AMD and the exact same flake and versions i'm using on my desktop (except for AMD drivers instead of Nvidia) it starts without issue, so i guess it's Nvidia

i got open set to true on my nvidia conf but i doubt that is the issue, and it was working ok before with it.

Edit: cannot comment on orca slicer since since the last update it fails to build and there is a PR open which hasn't reached unstable yet

Edit2: can confirm orca-slicer package behave the same now that i managed to make it compile again
