From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Wed, 27 Dec 2023 15:17:11 +0000
Message-ID: <276997.c1870398069@nixpkgs.nixlore.dev>
In-Reply-To: <276997@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#issuecomment-1870398069
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@D3vil0p3r the PR is not building because you are not in the maintainers list. Can you please create a commit (it can be on this PR) adding yourself to `lib/maintainers/maintainers-list.nix`?

I recommend having this commit first, then having the package commit after that (to make any corrections easily)
