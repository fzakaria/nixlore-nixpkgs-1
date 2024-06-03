From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-auth: fix enable option description
Date: Mon, 03 Jun 2024 09:34:09 +0000
Message-ID: <316732.r2093318110@nixpkgs.nixlore.dev>
In-Reply-To: <316732@nixpkgs.nixlore.dev>
References: <316732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316732#pullrequestreview-2093318110
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe things like this should be done by a linter if deemed important enough. Or just merged by a committer, which I am not atm.

Removing the duplicate "Enable" is useful, but if we do so here, why not tree-wide? A simple, naive `rg -i 'mkEnableOption "enable'` in a nixpkgs master checkout implies that this isn't the only package making that particular mistake.

I personally see little value in myself manually reviewing aesthetic details like these seem to be and would appreciate it if  you could avoid pinging me on them in the future. :)
