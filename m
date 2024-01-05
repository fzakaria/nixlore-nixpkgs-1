From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: add mainProgram
Date: Fri, 05 Jan 2024 14:34:39 +0000
Message-ID: <278933.c1878776399@nixpkgs.nixlore.dev>
In-Reply-To: <278933@nixpkgs.nixlore.dev>
References: <278933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278933#issuecomment-1878776399
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "pull"?

If a user overrides the `pname`, it would recursively change the repo to be fetched in `fetchFromGitHub` too, which likely will not be the correct repo if it even exists. Also, see here: https://github.com/nix-community/nixpkgs-lint/issues/21

> Anyway, `pname` has nothing to do with this PR and should not be included in this PR.

This is true for commits, not PRs; a PR can include more changes since it's working on the same package.
