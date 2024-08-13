From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Tue, 13 Aug 2024 22:26:54 +0000
Message-ID: <332612.r2236649230@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#pullrequestreview-2236649230
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Requesting changes for the following:

1. Explanation and ideally removal of the `builtins.path` addition.
2. Explanation and ideally removal of the `|| return` in `installBin`.

I'd also love to see the following changes, but they do not block the PR:

1. Use of `testers.testEqualContents` as a way to validate that the directory structure produced looks _exactly_ a certain way.
2. Use of a `nix*Log` function instead of a direct check of the `$NIX_DEBUG` environment variable.
3. Use of `makeSetupHook`'s `passthru` parameter rather than `overrideAttrs`.
