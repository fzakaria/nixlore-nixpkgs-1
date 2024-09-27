From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.4 -> 3.5
Date: Fri, 27 Sep 2024 13:32:06 +0000
Message-ID: <344844.c2379296069@nixpkgs.nixlore.dev>
In-Reply-To: <344844@nixpkgs.nixlore.dev>
References: <344844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344844#issuecomment-2379296069
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://github.com/NixOS/nixpkgs/tree/14d4ef8a2e575a25d0a2bfa9ed790a21c6ddc41c/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86-64
- [x] executables tested on x86-64
- [ ] all depending packages build

Not applicable:

- [ ] ~~patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed~~
- [ ] ~~patches that are remotely available are fetched rather than vendored~~

Works nice on my machine, some things tested:

- [x] changed key bindings
- [x] split windows
- [x] individual status line with variable expansion and colors

##### Comments

Looks really good, I recommend merging.
