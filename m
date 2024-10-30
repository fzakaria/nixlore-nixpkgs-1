From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rename `openzfs_unstable` to `openzfs_staging`
Date: Wed, 30 Oct 2024 14:30:27 +0000
Message-ID: <342339.c2447349560@nixpkgs.nixlore.dev>
In-Reply-To: <342339@nixpkgs.nixlore.dev>
References: <342339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342339#issuecomment-2447349560
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it’s not `openzfs_`, just `zfs_` :)

I agree the name is not the best. The thing I like about “unstable” is that it (I hope) implies some, well *instability* in it. It is pre-release software, and there are risks with that. (Personally, I think it’s a bit crazy to run a pre-release version of a filesystem just to use a newer Kernel version, but that’s me, and everyone has different trade-offs for their use-cases.)

Some trouble comes in in the current scenario, where it’s a “real” tagged pre-release rather than just a branch tip. I think also some may view a major or minor release (e.g. 2.2→2.3-rc) as different than staging for the next point release. I don’t really know of any other packages in nixpkgs that have this issue—most of them, I think, have their pre-release version be a semi-arbitrary recent commit on e.g. master.

I’ve updated the package description in https://github.com/NixOS/nixpkgs/pull/352386 a bit to clarify, let me know what you think there.
