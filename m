From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name test that fails multiple validity checks
Date: Thu, 04 Jan 2024 21:14:01 +0000
Message-ID: <278687.c1877768287@nixpkgs.nixlore.dev>
In-Reply-To: <278687@nixpkgs.nixlore.dev>
References: <278687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278687#issuecomment-1877768287
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah one thing, check out the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), in particular:
- Only use a single commit for this change
- Use `tests.nixpkgs-check-by-name: ...` as the prefix of the commit, this will also automatically trigger CI to build it
