From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document security expectations for new packages
Date: Sat, 17 May 2025 07:15:53 +0000
Message-ID: <405187.c2888168817@nixpkgs.nixlore.dev>
In-Reply-To: <405187@nixpkgs.nixlore.dev>
References: <405187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405187#issuecomment-2888168817
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Packages with large attack surfaces (e.g. browsers) require an active committer as a maintainer

I see your point, but not sure i fully agree currently.
I'd immediately agree that yes, a committer stepping up and maintaining a fast-moving target (as you do with Firefox) is good and helps keep users safe. However: Your wording prohibits someone from picking up maintainer status if there is a document basically saying they need commit bit first, and committer requires taking responsibility. This is a chicken-and-egg problem.

If i were to add a point like that, I'd be very verbose that is specifically about *new* packages, as some (non-committer) maintainer stepping up is still preferable to having no listed active maintainer. As such, adoptions should explicitly be fine, even by non-committers.
