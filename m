From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "netpbm: 11.8.1 -> 11.8.2"
Date: Fri, 20 Dec 2024 23:42:24 +0000
Message-ID: <366656.c2557887013@nixpkgs.nixlore.dev>
In-Reply-To: <366656@nixpkgs.nixlore.dev>
References: <366656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366656#issuecomment-2557887013
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with ofborg, the current actions and rebuild-amount.sh is that none of them eval nixos tests. Basically, if it is referenced in nixos/lib/test-driver, then it is expensive.
