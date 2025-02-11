From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scooter: init at 0.1.1
Date: Tue, 11 Feb 2025 16:49:07 +0000
Message-ID: <356310.c2651426431@nixpkgs.nixlore.dev>
In-Reply-To: <356310@nixpkgs.nixlore.dev>
References: <356310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356310#issuecomment-2651426431
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi all, hoping I might be able to get some pointers on this - it looks like there were [a couple of automated PRs](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+scooter) to bump the version of scooter but now it appears to be stuck on 0.2.1, when the latest version is 0.2.3. (While 0.2.3 is only a few days old, 0.2.2 was released a few weeks ago.) Any ideas about what could be causing this? I'm not very familiar with Nix so I'd really appreciate any pointers 🙏

Hi @thomasschafer, thanks for checking what is going on with the updates.

The automated package updates are created by [nixpkgs-update](https://nix-community.github.io/nixpkgs-update/#introduction). The logs for scooter updates of nixpkgs-update are available [here](https://nixpkgs-update-logs.nix-community.org/scooter/).

For the 0.2.1 -> 0.2.2 update, we have a [failing test](https://nixpkgs-update-logs.nix-community.org/scooter/2025-02-02.log).

Do you have an idea why this test might have failed?
