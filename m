From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Mon, 09 Jun 2025 21:43:38 +0000
Message-ID: <294329.c2957106060@nixpkgs.nixlore.dev>
In-Reply-To: <294329@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#issuecomment-2957106060
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ShamrockLee, would this now want to use `lib.extendMkDerivation` now?

`fetchFromGitHub` chooses to base itself on either `fetchzip` or `fetchgit` based on arguments it takes, which is logically impossible to fit into `lib.extendMkDreivation` or override by `overrideAttrs`.
