From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.*: disable strictDeps
Date: Thu, 25 Jul 2024 05:19:59 +0000
Message-ID: <329822.c2249471360@nixpkgs.nixlore.dev>
In-Reply-To: <329822@nixpkgs.nixlore.dev>
References: <329822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329822#issuecomment-2249471360
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't mind this as a solution, but also, things really shouldn't break here really, and most if not all the inputs should be in their right places already. I can try rebuilding kdePackages with your patch applied, or we can do it in a staging cycle.

there are 400 packages and while not all of them break may of them do. i ran 112 of the packages. 41 passed, 71 failed and then i just skipped all of the rest of the kde packages.

[edit] though, looking at the logs 70 of them were failing due to Could NOT find Gettext (missing: GETTEXT_MSGMERGE_EXECUTABLE but there could be other failures beyond that one.
