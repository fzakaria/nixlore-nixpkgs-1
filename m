From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Mon, 30 Jun 2025 23:41:23 +0000
Message-ID: <421313.r2973074048@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#pullrequestreview-2973074048
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Two requests:

1. Please split the change to `fetchhg` into its own PR.
2. Please use `lib.extendMkDerivation` instead of `makeOverridable` to implement it.

This function has been designed to work through an astonishing number of corner cases and is the right choice for creating "build helpers" like `fetchhg`.

cc @ShamrockLee
