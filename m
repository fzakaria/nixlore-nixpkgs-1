From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umr: unstable-2022-08-23 -> 1.0.8
Date: Wed, 31 Jan 2024 15:25:25 +0000
Message-ID: <281348.c1919333160@nixpkgs.nixlore.dev>
In-Reply-To: <281348@nixpkgs.nixlore.dev>
References: <281348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281348#issuecomment-1919333160
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you test the advanced use-case?

That would be debugging GPU hangs, which is a rather complicated thing. It needs two machines, an application that hangs the GPU and then one would use umr to look at the hanging state from the second machine.
I don’t have enough time to test it myself.

On the other hand, I never experienced problems with umr (updates), so I think it’s fine to push updates without testing all the things :)
