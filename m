From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Mon, 30 Dec 2024 14:54:14 +0000
Message-ID: <369386.c2565583496@nixpkgs.nixlore.dev>
In-Reply-To: <369386@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#issuecomment-2565583496
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is mostly fine now. There are still things to do though:

If you're going to be maintaining this package, you're going to need to add yourself as the maintainer for it.
([CONTRIBUTING.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) has a section about adding yourself to the maintainer list.)

Also, as it stands now, the PR has multiple commits, but there should only be one commit per area changed (in this case, you only added 1 package, so there should be 1 commit for that)
If you need help with this, see https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing

There should also be a separate commit which adds you to the maintainer-list. This commit should come before the package commit.
