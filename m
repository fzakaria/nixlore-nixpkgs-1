From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Thu, 16 Nov 2023 06:57:46 +0000
Message-ID: <267640.c1813887081@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1813887081
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>maybe I should cherry pick the commits that add me as a maintainer and merge them to master?

I think that would be the best option. ``linux_bcachefs_testing`` is now deprecated with this PR so I would suggest taking everything except changes to that and the ``util-linux`` changes and put it into master.
IIRC the ``util-linux`` changes are the blocking factor, and I imagine the reason why it's not in master yet is because of the cryptsetup testing issues.
Speaking of which, when is ``util-linux`` getting official bcachefs support? It's in ``linux-next`` now so I can't imagine it's too far from now...
