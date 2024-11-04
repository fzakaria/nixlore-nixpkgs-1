From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher 1.1.0 -> 1.1.1
Date: Mon, 04 Nov 2024 17:08:10 +0000
Message-ID: <353151.c2455255724@nixpkgs.nixlore.dev>
In-Reply-To: <353151@nixpkgs.nixlore.dev>
References: <353151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353151#issuecomment-2455255724
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for what it's worth, I was waiting for the nixpkgs-update bot @r-ryantm to make this PR (see https://nixpkgs-update-logs.nix-community.org/xivlauncher/2024-11-03.log); I was aware of the new upstream release, but chose to wait for the automated update because the release fixes no critical issues.

the main benefit of letting r-ryantm create a PR is that I _believe_ it's still only possible to use nixpkgs-merge-bot on PRs authored by that account. let's try anyway:

@NixOS/nixpkgs-merge-bot merge
