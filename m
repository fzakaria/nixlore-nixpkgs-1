From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Wed, 23 Oct 2024 16:25:31 +0000
Message-ID: <350736.c2432790976@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2432790976
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure it's relatively straight forward to make pyproject work in a flat directory, which would be better imo. I'd rather be slightly off of Python standards than have a tiny ancillary package with an absurd amount of boilerplate structure.

Don't know how that's done off of the top of my head, but that's more to do with me not being able to think straight right now than anything else lol. Update script structure isn't a blocker by any means, and it can be cleaned up later.
