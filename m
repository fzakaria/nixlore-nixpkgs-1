From: "mrkline" <mrkline@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] nixos/snapper: Add peristentTimer option to config
Date: Mon, 20 May 2024 08:37:39 +0000
Message-ID: <312549.c2119956990@nixpkgs.nixlore.dev>
In-Reply-To: <312549@nixpkgs.nixlore.dev>
References: <312549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312549#issuecomment-2119956990
X-GitHub-Login: mrkline
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AIUI `cherry-pick -x` adds a line referencing the commit it's coming from - I've done that (and referenced the PR).

And it's not a cherry-pick (neither manual nor auto-backported), as the commit message notes - I've changed it to match the rest of the module's args in 23.11
