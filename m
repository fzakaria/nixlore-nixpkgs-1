From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 05:01:01 +0000
Message-ID: <317959.c2155810115@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2155810115
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this, @mweinelt, and sharing the list of `x86_64-linux` rebuilds. Which command(s) did you use to generate the list?

I thought that the rebuilds might've come from the changes to `meta.description` in `pkgs/stdenv/generic/default.nix`, but reverting that change unfortunately did not decrease the number of rebuilds.
