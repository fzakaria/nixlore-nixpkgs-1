From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] forgejo: refactor to support multiple versions, 7.0.5 -> 8.0.0, forgejo-lts: init at 7.0.6
Date: Thu, 01 Aug 2024 13:18:11 +0000
Message-ID: <331187.c2263021242@nixpkgs.nixlore.dev>
In-Reply-To: <331187@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187#issuecomment-2263021242
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least according to the github view, generic.nix is considered a new file and package.nix is just a modification. I'd say just go ahead and format it in that case since history is likely lost anyway.

Just for the sake of completeness:

We did not lose the history :)

It's just how GitHub (and by proxy git) renders diffs of /multiple commits/ in a PR where a file gets renamed and then, in a follow-up commit, a new file gets created at the other file's original location.

See https://github.com/NixOS/nixpkgs/blame/master/pkgs/by-name/fo/forgejo/generic.nix
and https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/fo/forgejo/generic.nix where it reads

> Renamed from pkgs/by-name/fo/forgejo/package.nix (Browse History)

at the bottom.
