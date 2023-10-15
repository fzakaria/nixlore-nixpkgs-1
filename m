From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hostname --fqdn` broken with nsncd
Date: Sun, 15 Oct 2023 22:12:30 +0000
Message-ID: <261269.c1763518173@nixpkgs.nixlore.dev>
In-Reply-To: <261269@nixpkgs.nixlore.dev>
References: <261269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261269#issuecomment-1763518173
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is most likely https://github.com/nix-community/nsncd/pull/9.

We wanted to polish that PR in the next days, and once merged, bump our nixpkgs pin (and resurrect the upstreaming attempts).

If you want, can you check if using nsncd from this PR fixes the problem for you?
