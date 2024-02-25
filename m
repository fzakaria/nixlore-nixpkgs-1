From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Sun, 25 Feb 2024 08:31:54 +0000
Message-ID: <288104.c1962856515@nixpkgs.nixlore.dev>
In-Reply-To: <288104@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#issuecomment-1962856515
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you also have a PR for https://github.com/NixOS/nixpkgs/pull/290280 which seems to be the precursor to dbd. not sure why both are necessary, or any, there seem to be many ways to create encrypted connections between machines these days -- can even just run ssh as a non-root user.

Mmm if you are dealing with an hardened target machine with 22 port filtered/closed, dbd can be a good solution, since we can choose to listen on any available port we wish. About the PR above, we can proceed with dbd and close sbd.
