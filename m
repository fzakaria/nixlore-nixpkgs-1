From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.24
Date: Mon, 17 Feb 2025 15:48:49 +0000
Message-ID: <381448.c2663493673@nixpkgs.nixlore.dev>
In-Reply-To: <381448@nixpkgs.nixlore.dev>
References: <381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2663493673
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay but those already have a pinned go version, doesn't this PR only affect modules that require the latest golang version? I guess packages that require a specific go version and don't use it could be considered a packaging error instead of a "go update blocked because it broke package XYZ".

See [my previous comment](https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2662483891). We (as in the Go team) need to write down how we do things and what package maintainers and toolchain users can expect.

Also, there is no hard blocker merging this PR, just some considerations regarding potential fallout.
