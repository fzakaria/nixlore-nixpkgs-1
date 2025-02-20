From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib/types: init {types.attrsWith}"
Date: Thu, 20 Feb 2025 22:05:34 +0000
Message-ID: <361334.c2672795281@nixpkgs.nixlore.dev>
In-Reply-To: <361334@nixpkgs.nixlore.dev>
References: <361334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361334#issuecomment-2672795281
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, turns out the problem was a simple typo (https://github.com/NixOS/nixpkgs/pull/382856) and it wasn't detected because the `lib` tests weren't being run by CI (ofborg still existing but slow, and the new [eval-lib-tests.yml](https://github.com/NixOS/nixpkgs/blob/f9b81f4f84a7819b5d26518ee8878e0720b0b3a5/.github/workflows/eval-lib-tests.yml) not existing at the time)
