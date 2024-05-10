From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: nixVersions.unstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest.
Date: Fri, 10 May 2024 15:33:25 +0000
Message-ID: <310615.c2104815476@nixpkgs.nixlore.dev>
In-Reply-To: <310615@nixpkgs.nixlore.dev>
References: <310615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310615#issuecomment-2104815476
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where the difference is between nixVersions.git and nixVersions.latest?

That is also explained in the error.

> I dont set the option nixVersions.unstable anywhere st the moment.

It's not an "option", it's a package. The option would be `nix.package`. Possibly some module that your config depends on sets that option for you.
