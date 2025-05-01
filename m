From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Thu, 01 May 2025 22:52:28 +0000
Message-ID: <402991.c2845943049@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2845943049
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Regardless we should just make sure that we don't duplicate pings, because it will (in the current state).

Long term I definitely agree with s.n.o listing teams. However, I don't think Repology much cares. The maintainers attribute is an external API contract that we have effectively created with them to display maintainers, so "maintainers are just inclusive of members of all teams" is the way to avoid breaking it. And we should generally try to avoid breaking external API contracts.

Speaking of which, we may want to also deduplicate maintainers in the eval in case someone is on more than one team maintaining something.
