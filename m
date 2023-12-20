From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers-list.nix: allow maintainer contact using Discourse
Date: Wed, 20 Dec 2023 07:18:52 +0000
Message-ID: <275059.c1863966995@nixpkgs.nixlore.dev>
In-Reply-To: <275059@nixpkgs.nixlore.dev>
References: <275059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275059#issuecomment-1863966995
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Additionally, since the Discourse server is ran under control of the NixOS foundation
> 
> Well, yes and no. It is kindled hosted by Flying Circus but the moderation and so on is done by community members.

Having the hosting part outsourced to a separate entity is not too uncommon. The important question would be whether someone out of the community has access to the database and would thus be able to migrate the Discourse to a different hosting in the event that this would become necessary. If so, I would call that "control" in this context.

The hosting by Flying Circus might imply that an EU standard regarding data protection would apply for that part. This might also be relevant for some maintainers.
