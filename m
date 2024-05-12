From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4
Date: Sun, 12 May 2024 23:15:34 +0000
Message-ID: <309454.c2106405521@nixpkgs.nixlore.dev>
In-Reply-To: <309454@nixpkgs.nixlore.dev>
References: <309454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309454#issuecomment-2106405521
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just used:

`git cherry-pick -x c6a3a06e5dec34aaaf80576760a81973644e3864 2cbe0633194e987048207cd79a662ce761f56457 a1dcb54257af49396329dc8467a465b21d7746b9`

And then fixed the patches prior to each `git cherry-pick --continue`.

I wonder if it's because it signed the merge commits with my GPG key afterwards...
