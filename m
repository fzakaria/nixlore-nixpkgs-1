From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Sun, 06 Apr 2025 04:48:42 +0000
Message-ID: <394797.r2745037509@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#pullrequestreview-2745037509
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nevermind, I did miss something obvious, sorry! This seems like a good change. I'm wondering if we can also add the members of a team to `meta.maintainers` automatically so team-maintained packages don't appear as unmaintained to consumers of `meta.maintainers` in a follow-up PR.

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
