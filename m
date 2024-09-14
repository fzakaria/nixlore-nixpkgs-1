From: "mahtaran" <mahtaran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-contributors-cli: init at 6.26.1
Date: Sat, 14 Sep 2024 21:08:14 +0000
Message-ID: <341464.c2351155892@nixpkgs.nixlore.dev>
In-Reply-To: <341464@nixpkgs.nixlore.dev>
References: <341464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341464#issuecomment-2351155892
X-GitHub-Login: mahtaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution!
> 
> Could you package this with `yarnConfigHook` and so on? [nixos.org/manual/nixpkgs/unstable#javascript-yarn](https://nixos.org/manual/nixpkgs/unstable/#javascript-yarn) Unfortunately, we can no longer accept new `nodePackages`. see #229475

Ah! Thanks for the information. I wondered why the script took so long to build …

I've attempted reimplementing this with the newer method, but ran into some issues with the lockfile as the upstream repo doesn't provide one. It seems like something goes wrong when prefetching the dependencies. Any clue as to what could be causing this?
