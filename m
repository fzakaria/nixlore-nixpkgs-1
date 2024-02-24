From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rPackages.hdf5r: fix compile error
Date: Sat, 24 Feb 2024 20:15:05 +0000
Message-ID: <291004.c1962703568@nixpkgs.nixlore.dev>
In-Reply-To: <291004@nixpkgs.nixlore.dev>
References: <291004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291004#issuecomment-1962703568
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For curiosity's sake, if we wished to be on the latest version, would we need to overlay this definition?

For curiosity's sake, I'm overriding the version and src of hdf5_1_10 with those of hdf5. if that works, we'd have the latest version compiled without cmake - best of both worlds. And we wouldn't have to update hash at each version bump ;) Let's see how that works !
