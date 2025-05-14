From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 08:08:11 +0000
Message-ID: <406531.c2879202439@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2879202439
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome, thanks! Overall, want to merge asap. The only parts I felt any opposition to are `Archs` and the exposure of the complete lib as public api.

Alright, you've won me over on `arches` vs `archs` -- I'll change it back to `archs` when I get a chance.

As for the library, are the leading underscores and added comments not enough? I'm okay with making more of it private (in the same way as before, with underscores and comments) -- I really just want to be able to re-use it immediately.

> Synchronization-wise, would be nice to come up with something regarding the `data.nix` comment.

Agreed! Brain is all out, so I'll have to come back around to this.

> I only briefly glanced at `cuda-packages.nix`, it's getting late on this hemisphere...

Sleep is good!
