From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fixed man page typo
Date: Sun, 23 Mar 2025 09:07:01 +0000
Message-ID: <383743.c2746102957@nixpkgs.nixlore.dev>
In-Reply-To: <383743@nixpkgs.nixlore.dev>
References: <383743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383743#issuecomment-2746102957
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not sure if I forgot or was it one of the first patches. I see the related section in `pkgs/README.md`.

But maybe I just looked that a bunch of other commits were structured like that, so I did the same. 128 commits: `git log --oneline | rg '^\w+ (docs?|nix|nixos|feat|build|update|fix|tweak)\(.*?\):'` (some of them are custom?).
