From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picard: pkgs/by-name migration
Date: Mon, 19 Aug 2024 13:49:24 +0000
Message-ID: <335810.c2296628477@nixpkgs.nixlore.dev>
In-Reply-To: <335810@nixpkgs.nixlore.dev>
References: <335810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335810#issuecomment-2296628477
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm just curious about it, as this is the first time I encounter this. Is there any discourse post about this?

You are right that it would be easier to apply as an automated rule of `nixfmt`, although I am not a particularly fan of the idea that it should be forced.

One of the main point that makes me appreciate the previous ordering, is that it keep things that are related into groups, unlike the alphabetical one. (For instance, a python package with many dependencies would seen them as one "block" of argument which is itself alphabetically sort, rather than being scattered around).

In any case, I believe the final say should be to the package maintainer (unless this becomes official)
