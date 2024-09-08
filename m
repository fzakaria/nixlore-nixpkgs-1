From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen: drop 4.16
Date: Sun, 08 Sep 2024 23:10:11 +0000
Message-ID: <340609.c2336856241@nixpkgs.nixlore.dev>
In-Reply-To: <340609@nixpkgs.nixlore.dev>
References: <340609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340609#issuecomment-2336856241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM in principle. I worry about incorrectly claiming that 4.16 has left upstream security support prematurely, though. I personally think that dropping 4.16 without message would be acceptable in this case, as it has only been in the tree for a month, and has not really been in a state where users can directly use it without getting deep into the weeds in that time; I would strongly suspect that anyone putting in the work to use such an experimental feature would not choose to start by using a version that was a few months from deprecation, and would be savvy enough to find out why this happened even if they did.

Does Xen have a regular release/deprecation schedule that means they’ll always be deprecating a version shortly after our November releases? If so, perhaps we could instead reword the message to say that it’s either unsupported or will very soon be, or something, so that we can mark the versions about to be insecure before release as common practice.
