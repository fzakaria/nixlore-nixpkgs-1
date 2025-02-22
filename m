From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "drawio: update license"
Date: Sat, 22 Feb 2025 22:06:20 +0000
Message-ID: <384168.c2676423463@nixpkgs.nixlore.dev>
In-Reply-To: <384168@nixpkgs.nixlore.dev>
References: <384168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384168#issuecomment-2676423463
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a good idea?

The readme says:


> The minified code authored by us in this repo is licensed under an Apache v2 license, but the sources to build those files are not in this repo. This is not an open source project.

It seems like quite a hack if someone can just, e.g., compile a binary and then declare that binary to be GNU GPLv3, but you have to use a disassembler and a debugger. I would consider that a special case of a general principle that, for something to qualify for an 'open source' license, source code that's directly _intended for editing_ ought to be available.

With scripted languages that can be minified vs whitespaced, commented, and clearly labeled -- the line between source code and build product can get a little hairier, but I think NixOS ought to err on the side of this sort of thing being considered `unfree`. What do you think?
