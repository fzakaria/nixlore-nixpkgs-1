From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Thu, 05 Dec 2024 17:14:31 +0000
Message-ID: <355973.c2520956528@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2520956528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't because I think it's a nice-to-have rather than a necessity. I'd expect people to just change it out organically as they update packages.

Well, you could argue that a very long time will go by before most people become actually aware of this if the change has not been applied widely. If I would give it a go, do you think it could be accepted ?



> Perhaps we could teach @r-ryantm to change `rev = version` for `tag = version` though.

Yes, definitely. And [nix-update](https://github.com/Mic92/nix-update/) as well (cc @Mic92).
