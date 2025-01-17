From: "pirate" <pirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 17 Jan 2025 22:33:56 +0000
Message-ID: <354836.c2599321075@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#issuecomment-2599321075
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah wow I didn't realize ya'll had started this. Please beware ArchiveBox v0.8.x-rc is still very much in flux and none of it is guaranteed to stay the way it is. Thank you for all of the effort you've put in so far here, and I apologize in advance for any extra work created for nix people as a result of my work on v0.8.x breaking things.

I recommend waiting until v0.9.0 drops before investing tons of hours packing stuff, v0.9.0 will be the first new stable release incorporating the learnings from the v0.8.x pre-releases.

v0.8.x should really be thought of as a private beta only. Because the project is open source there's no point in making anything actually "private". A few of the beta RCs break migrations, delete data in some edge cases, and have other rough edges, if a user really wants to run it they should be willing to build the project from source.

Making pre-releases too accessible is a lesson I should know by now, sorry, of course people are excited to use public betas early and want to get them working in their environments. I just have to balance keeping it easy for core ~30 devs who beta test ArchiveBox RCs, and keeping the experience good for the average user who isn't ready to face weird BETA bugs and lose data.
