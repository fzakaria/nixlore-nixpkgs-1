From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.findpython: add nixpkgs python to list of python_cmds
Date: Wed, 12 Mar 2025 08:23:54 +0000
Message-ID: <387365.c2717024242@nixpkgs.nixlore.dev>
In-Reply-To: <387365@nixpkgs.nixlore.dev>
References: <387365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387365#issuecomment-2717024242
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still unconvinced that nix python should be a fallback. That goes against the reproducibility principle, and the `python_cmds` list will be vastly different for everyone. I realise that forcing nix python makes this package kind of unnecessary, but I also believe that that is the whole point.
