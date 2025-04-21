From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: switch instances of lib.teams.*.members to the new meta.teams attribute
Date: Mon, 21 Apr 2025 05:17:28 +0000
Message-ID: <400458.c2817653729@nixpkgs.nixlore.dev>
In-Reply-To: <400458@nixpkgs.nixlore.dev>
References: <400458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400458#issuecomment-2817653729
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this makes sense, but maybe `with teams; [ foo ]`, like we usually do with `with maintainers; [ bar ]`?

Feel free to do so later on, but that's a bit too advanced for my `sed` scripts. I'm just loosely maintaining the definition styles for each package individually, instead of enforcing a consistent style.
