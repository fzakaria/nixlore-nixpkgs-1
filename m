From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 14:02:47 +0000
Message-ID: <325909.c2220596782@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#issuecomment-2220596782
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say let's do one thing at a time. Getting it fixed and unblocking AMD GPU users is more important imo. As I understand it, the update is also a bit more involved, so could take additional time.

Yeah, If I were to try bumping i'd be interested in trying to remove the disabled tests and might have to update patches to see what succeeds and the compile times for this are pretty long.

EDIT: With that said, I am curious about bumping it so I'll try doing it locally and see how it goes and if I am able to get through it I'll open a PR for the bump.
