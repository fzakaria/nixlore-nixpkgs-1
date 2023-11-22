From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: certmgr-selfsigned is now an alias
Date: Wed, 22 Nov 2023 12:37:03 +0000
Message-ID: <268975.c1822694026@nixpkgs.nixlore.dev>
In-Reply-To: <268975@nixpkgs.nixlore.dev>
References: <268975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268975#issuecomment-1822694026
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Why do we need that alias, again? 🤔

Previously to this PR, `certmtgr-selfsigned` was `certmgr` with extra patches which make it possible to use a self-signed CA or such.

Those patches have been merged upstream a while back, so the variant isn't needed, but it seemed best not to immediately break configurations etc. that used it; old aliases are regularly pruned from `aliases.nix` so it will eventually be gone anyhow.

> (I'll remove my name from the maintainers list after getting this across the finish line, can't say I've been following its development at all these last few years 😓)

Thanks, I'd appreciate the help: I only ran into this package in the dashboard with Hydra failures but have little clue about the Kubernetes module, so delving into the NixOS tests' failures was a touch overwhelming  :sweat_smile: 

Feel free to push to the PR's branch, either with fixes or with a commit dropping maintainership.
