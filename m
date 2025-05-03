From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-typescript-api: init at 13.2.2
Date: Sat, 03 May 2025 23:06:21 +0000
Message-ID: <362472.r2813318632@nixpkgs.nixlore.dev>
In-Reply-To: <362472@nixpkgs.nixlore.dev>
References: <362472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362472#pullrequestreview-2813318632
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me (just ran `--help`) on both `x86_64-linux` and `aarch64-darwin`.

@angelodlfrtr just as a heads up, since someone with actual commit access may ask for this: the [Nixpkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/b440606b4212f01eac9d24e5fbb9ab0b281b5548/CONTRIBUTING.md#commit-conventions) say this, so you may want to split your one commit into two:

> When adding yourself as maintainer in the same pull request, make a separate commit with the message `maintainers: add <handle>`. Add the commit before those making changes to the package or module.

Reviewed-by: samestep <samestep@users.noreply.github.com>
