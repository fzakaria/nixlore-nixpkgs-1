From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pre-commit: fix import bug for built-in hooks
Date: Fri, 20 Sep 2024 11:23:45 +0000
Message-ID: <342436.r2317987615@nixpkgs.nixlore.dev>
In-Reply-To: <342436@nixpkgs.nixlore.dev>
References: <342436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342436#pullrequestreview-2317987615
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/issues/272178 and more specifically https://github.com/NixOS/nixpkgs/pull/272179 might be relevant here.

In my understanding we are patching an extra feature in upstream software to work around long-standing quirks of nixpkgs python handling.
This isn't pretty, but fine with me as it seems to solve actual problems for which I don't have quick & easier solution.

But might be worth documenting it a bit further or put out a warning? From reading the code, I think a user running into broken system hooks might have to read this nix code to learn that there are meta builds as well?
