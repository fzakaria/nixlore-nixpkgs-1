From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 10 Jan 2025 20:56:50 +0000
Message-ID: <362637.c2584150455@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2584150455
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Electron is not cached ATM, so we need to wait for a bit to test it.

Just as a fyi:

You can usually base your PR on `nixos-unstable-small` or even `nixos-unstable`, target `master` and not run into merge-conflicts.

In this case, for electron to be cached, you would use `nixos-unstable`.

You can also rebase onto `nixos-unstable` locally, keep the remote as is, iterate and do your tests or whatever, and then rollback locally to the original base again.
