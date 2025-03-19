From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 19 Mar 2025 13:05:00 +0000
Message-ID: <316668.c2736567867@nixpkgs.nixlore.dev>
In-Reply-To: <316668@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#issuecomment-2736567867
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I edited this to use `fetchedSourceNameDefault` instead of `nameSourcesPrettily`, and changed the type to be a simple `enum`.

<strike>
`nixfmt` check fails, but I have no idea on which file. All files I think are ok to be touched pass `nixfmt` without changes locally.
I don't think re-formatting of files under `pkgs/top-level` should be done in this PR.
/cc @infinisil
</strike>

A simple way to see which files fail the checks, except to run those checks yourself, would be nice, though.
