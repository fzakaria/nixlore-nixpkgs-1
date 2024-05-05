From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-ditaa: init at 1.0.2
Date: Sun, 05 May 2024 21:17:45 +0000
Message-ID: <309307.c2094953953@nixpkgs.nixlore.dev>
In-Reply-To: <309307@nixpkgs.nixlore.dev>
References: <309307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309307#issuecomment-2094953953
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your commits are breaking [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) please rebase.

In your case reword 0ad26116451959411b9db22acf5cef3c0f766c9b to `maintainers: add rconybea` and squash 2df67b65a0502ede639d177e77f0ba715db2a69c into 18ec38b2ca3b1a108d1b07f803ede00a9a0a789a and reword 18ec38b2ca3b1a108d1b07f803ede00a9a0a789a to `sphinxcontrib-ditaa: init at 1.0.2`

Please also change your PR title to: `sphinxcontrib-ditaa: init at 1.0.2` as well.
