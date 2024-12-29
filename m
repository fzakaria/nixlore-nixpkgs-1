From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Sun, 29 Dec 2024 19:27:20 +0000
Message-ID: <369216.c2564818953@nixpkgs.nixlore.dev>
In-Reply-To: <369216@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#issuecomment-2564818953
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have (so far) not added any tests. Will that be necessary for this change?

Also, the creation of the `datadir` according to the `tmpfiles` thingy didn't work for me doing a `nixos-rebuild test`. I don't know, does that need a reboot or is it somehow incorrectly done? For now, I've just created the directory manually and it does work
