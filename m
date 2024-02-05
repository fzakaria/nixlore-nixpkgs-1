From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Mon, 05 Feb 2024 21:17:19 +0000
Message-ID: <285888.c1928109579@nixpkgs.nixlore.dev>
In-Reply-To: <285888@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#issuecomment-1928109579
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure how these work, but I don't really know if this was the correct move?

@fin444, you can try the command as follows to check whether the update script works.
```bash
nix-shell maintainers/scripts/update.nix --argstr package onlyoffice-<version>
```
