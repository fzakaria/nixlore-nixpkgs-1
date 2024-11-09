From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sat, 09 Nov 2024 22:11:57 +0000
Message-ID: <330457.c2466478667@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#issuecomment-2466478667
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Thank you so much for your review!

I would need some elaboration on the `nativeBuildInputs` idea.

> I also wonder if you need to copy the contents from fetchresult, and whether you could just make out be a symlink to the fetchresult.

yes, except when `leaveDotGit = false`.
