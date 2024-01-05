From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flock: add mainProgram
Date: Fri, 05 Jan 2024 14:29:31 +0000
Message-ID: <278933.c1878769737@nixpkgs.nixlore.dev>
In-Reply-To: <278933@nixpkgs.nixlore.dev>
References: <278933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278933#issuecomment-1878769737
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overriding pname will break the pull

What do you mean by "pull"?

This package uses `pname` in `fetchFromGitHub` by using `rec`, which is perfectly fine and should not cause any problems.

Anyway, `pname` has nothing to do with this PR and should not be included in this PR.
