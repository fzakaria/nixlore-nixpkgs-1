From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electron-{source,bin,chromedriver}: 33.4.2 -> 33.4.3, 34.3.0 -> 34.3.2
Date: Wed, 12 Mar 2025 12:02:47 +0000
Message-ID: <387891.c2717660092@nixpkgs.nixlore.dev>
In-Reply-To: <387891@nixpkgs.nixlore.dev>
References: <387891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387891#issuecomment-2717660092
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387891-to-release-24.11 origin/release-24.11
cd .worktree/backport-387891-to-release-24.11
git switch --create backport-387891-to-release-24.11
git cherry-pick -x 0c455216836a483fceb6f411ef057cda0eb5fe07 e47ef3085afcfdbfbd664b9dabcc5a4d3c9713e7 dc2ed10ee49ac386df8ed6447ab4c5a68b304d31 50125f1cf438319423125195fb116cc8d261fc9c 7f558c5490fddf0cfc144379b84d110befe3b150 eb869b7c4e6fdebc26fc5eb9861e51ec819be7c5 178d473dcbf86c8faf9f33c608199da76ea01dfb
```
