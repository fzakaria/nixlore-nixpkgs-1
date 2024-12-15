From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] 6.4.22 --> 6.4.25
Date: Sun, 15 Dec 2024 12:30:48 +0000
Message-ID: <365270.c2543855226@nixpkgs.nixlore.dev>
In-Reply-To: <365270@nixpkgs.nixlore.dev>
References: <365270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365270#issuecomment-2543855226
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you amend your commit message to follow [Commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)? In this case, the commit should look like this: `praat: 6.4.22 -> 6.4.25`.

Additionally, your PR currently targets the branch `nixos-24.11`. For changes like these you should first target `master` and then someone can add the `backport release-24.11` label to bring this change to 24.11.

You can change the base branch of your PR using a rebase, but make sure to mark this PR as a draft before you push your rebased changes, as it might cause mass-pings to other people. If you need more help, feel free to ask here or in any of our community channels.
