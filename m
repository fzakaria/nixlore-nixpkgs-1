From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: signal-desktop
Date: Mon, 23 Jun 2025 15:14:09 +0000
Message-ID: <418971.c2996882073@nixpkgs.nixlore.dev>
In-Reply-To: <418971@nixpkgs.nixlore.dev>
References: <418971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418971#issuecomment-2996882073
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dyfrgi are you using `release-25.05` for your system?
You should probably be using `nixos-25.05` instead.

`release-25.05` is what Hydra consumes, builds and tests and then decides whether the `nixos-25.05` (channel and branch) should advance. `release-25.05` is more or less what `master` is for `nixos-unstable`.
See https://github.com/NixOS/nixpkgs/blob/cb6adfec42c3ff3c172be7777d9988d49e4b41c7/CONTRIBUTING.md#flow-of-merged-pull-requests
