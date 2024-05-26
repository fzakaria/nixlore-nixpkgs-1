From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-twitter: fix
Date: Sun, 26 May 2024 03:00:24 +0000
Message-ID: <314736.c2132041710@nixpkgs.nixlore.dev>
In-Reply-To: <314736@nixpkgs.nixlore.dev>
References: <314736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314736#issuecomment-2132041710
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, commit messages with `python3Packages.xxx:` will not trigger ofborg to build the package so need to specify a python version in the commit, eg: `python312Packages.python-twitter: fix build` or multiple versions like 
`python3{1,2}Packages.python-twitter: fix build` tho most people just specify one.

@ofborg build python312Packages.python-twitter
