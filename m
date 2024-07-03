From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 03 Jul 2024 07:59:02 +0000
Message-ID: <318015.c2205344474@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2205344474
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I decided I won't force myself to edit all of the `mkYarnPackage` packages myself, because many of these packages are too complex, and this is not worth waiting and risking merge conflicts. I opened https://github.com/NixOS/nixpkgs/issues/324246 to keep track of the attributes I won't modify here.

I also added documentation and I will mark this is ready for review after `nixpkgs-review` is green ~~(which I'm running now)~~.
