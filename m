From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cemu-ti segfaults with Qt 6.8
Date: Wed, 20 Nov 2024 09:30:35 +0000
Message-ID: <357141.c2488017721@nixpkgs.nixlore.dev>
In-Reply-To: <357141@nixpkgs.nixlore.dev>
References: <357141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357141#issuecomment-2488017721
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will need to be tested on MacOS to see if it should be marked as broken too.

For aarch64-darwin builds, CEmu doesn't compile at all (see [#356874](https://github.com/NixOS/nixpkgs/pull/356874#issuecomment-2483604352)). Also, the package is already marked broken for MacOS.

As for aarch64-linux, I can't replicate this issue.
