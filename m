From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 Jan 2025 22:26:00 +0000
Message-ID: <287923.c2620181477@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2620181477
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huge thanks to undefined-landmark for effectively resolving a couple blocking issues here, now as far as im concerned there is just the one left, the genINI type.
I think at this rate it would be more than fine to seperate the generated/declaritive config concern into a PR of its own, or take another approach to handling it, as the INI format that qbit uses seems to not match existing INI handling in nixpkgs from my memory.

for now I've just included their changes, removed resolved changes, and rebased onto master once again but there does seem to be some more changes required to have tests run, I've likely missed something.

as for the fitting type of genINI being a blocking issue, i would very much appreciate experienced contributors to nixpkgs comments on if thats absolutely true and why, as well as any recomendations for alternatives etc.
