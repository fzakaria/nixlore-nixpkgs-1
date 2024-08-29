From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Thu, 29 Aug 2024 04:57:54 +0000
Message-ID: <337109.r2267681634@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#pullrequestreview-2267681634
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [X] module path fits the guidelines
- [ ] module tests succeed on ARCHITECTURE (no NixOS test)
- [X] options have appropriate types
- [X] options have default
- [ ] options have example (no need here imo)
- [X] options have descriptions
- [X] no unneeded package is added to `environment.systemPackages`
- [X] `meta.maintainers` is set
- [X] module documentation is declared in `meta.doc`
- [X] a release notes entry for a module is present

##### Possible improvements

I'm not sure the `dataDir` option is actually useful. On my qBittorrent instance, which has around 500 active torrents, the profile directory takes only 42M of disk space. What actually would be useful is an option to change the default downloads directory.

Also a NixOS test would be great, but it's optional.

##### Comments

Looks good enough to me!

Reviewed-by: misuzu <misuzu@users.noreply.github.com>
