From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 24 Feb 2026 20:26:14 +0000
Message-ID: <379864.c3954530940@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3954530940
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to add a test? I'm thinking a very simple sha comparison between docopts.sh with replacement before and after an upgrade.

We may also want to consider that docopts.sh has not been updated in 6 years (last commit from 2020).

So maybe it's fine like this given that maybe there no update at all? In case development starts again we can revisit the choice (and feel free to ping me to help on this if it happens)
