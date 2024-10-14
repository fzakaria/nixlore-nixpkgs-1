From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 4.0.3 -> 4.1.0
Date: Mon, 14 Oct 2024 04:47:17 +0000
Message-ID: <348410.c2409937724@nixpkgs.nixlore.dev>
In-Reply-To: <348410@nixpkgs.nixlore.dev>
References: <348410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348410#issuecomment-2409937724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed all mypy errors in buildbot. Could do a "touch py.typed" in the buildbot main module? This allows us to do basic check types in buildbot-nix, which should make upgrades less scary.
I will try to get this file created next buildbot release. I would have already done though, if I had known that the release was due to happen.
