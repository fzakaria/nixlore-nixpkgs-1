From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior3: 3.1.0 -> 3.2.0
Date: Wed, 27 Nov 2024 21:37:07 +0000
Message-ID: <356198.c2504806498@nixpkgs.nixlore.dev>
In-Reply-To: <356198@nixpkgs.nixlore.dev>
References: <356198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356198#issuecomment-2504806498
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nixpkgs we don't merge master into PR branches, but rather we rebase, in order to keep the PR's commits list as clean as possible.

As for the build error, I verified it is still an issue myself now, and opened:

- https://github.com/GothenburgBitFactory/taskwarrior/issues/3705

In the meantime, this is marked as a draft, so no one will merge it by mistake.
