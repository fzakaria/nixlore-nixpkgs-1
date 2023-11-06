From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] build-fhsenv-bubblewrap: remove /usr/lib and /usr/lib32 from LD_LIBRARY_PATH
Date: Mon, 06 Nov 2023 23:11:23 +0000
Message-ID: <263378.c1797009378@nixpkgs.nixlore.dev>
In-Reply-To: <263378@nixpkgs.nixlore.dev>
References: <263378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263378#issuecomment-1797009378
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally not confident enough that this is safe for a release backport to approve, especially given that I'd be approving my own diff from the other PR.

While I'm not aware of any reported issues with the change in nixos-unstable it does have a potentially significant impact on library selection inside apps using fhs envs so I'm a bit nervous.
