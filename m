From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Tue, 31 Dec 2024 11:35:51 +0000
Message-ID: <369216.c2566373040@nixpkgs.nixlore.dev>
In-Reply-To: <369216@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#issuecomment-2566373040
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing yhe default to be var lib meillisearch and then having the tmprule to be unconditional simplifies quite a bit.

True, it would be simpler. However, it would mean that we use "something custom built" in all cases and no longer leverage the systemd's `StateDirectory` in the default case. I'm not sure if that may have any downsides
