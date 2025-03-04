From: "leonbreedt" <leonbreedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Tue, 04 Mar 2025 03:28:21 +0000
Message-ID: <305015.c2696089773@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2696089773
X-GitHub-Login: leonbreedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any solution? My local network Unifi controller is *quite* underpowered (4 cores, 8GB RAM, 64GB SSD, bare-metal). It seems unlikely that it would be able to build mongodb by itself - the last attempt ran out of disk space, and was OOM-killed before that.

How would I go about building it on a more powerful, same architecture, same nixOS version system, and re-using the binaries?

I have a flake-based setup for all my machines, and one of my machines has 64GB RAM, 2TB SSD, and has no problem building Mongo.
