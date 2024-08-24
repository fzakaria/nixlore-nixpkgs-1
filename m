From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tvheadend,antennas}: drop
Date: Sat, 24 Aug 2024 18:46:16 +0000
Message-ID: <336395.c2308492788@nixpkgs.nixlore.dev>
In-Reply-To: <336395@nixpkgs.nixlore.dev>
References: <336395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336395#issuecomment-2308492788
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Leaving the package without a maintainer seems like the best solution. Maybe someone will start maintaining it in the future. But in the meantime, other people who need this package, or at least the module, will not have the unnecessary problems that would be caused by removing both packages.

Keeping 4.2 gives us the problems of having to maintain an old end‐of‐life version of FFmpeg indefinitely when every other working source package in Nixpkgs has been migrated off it. It’s also already taken up limited maintainer resources from the rest of the tree multiple times as changes in other packages have caused it to break and need fixing by people who, like me, have no particular relevant interest or expertise in it. So while I don’t have any inherent objection to leaving the package abandoned for now, we do need to get it off 4.2, and unfortunately it seems like nobody knows enough about Tvheadend to be able to tell us what compatibility risks that would entail or help us mitigate them.

That’s unfortunate, but these kinds of issues are why keeping unmaintained packages around is a liability. I’ve already spent more time on this package than almost any other involved in the mass FFmpeg migration and I’m not sure a resolution is in sight. Hopefully @oneingan will reply to https://github.com/NixOS/nixpkgs/pull/332259#issuecomment-2305196447 soon; otherwise I think the best way forward is to drop the packages for now and revive them when someone who can maintain them steps up.
