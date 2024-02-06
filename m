From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bumped tectonic version to 0.15.0
Date: Tue, 06 Feb 2024 04:23:46 +0000
Message-ID: <286505.r1864254299@nixpkgs.nixlore.dev>
In-Reply-To: <286505@nixpkgs.nixlore.dev>
References: <286505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286505#pullrequestreview-1864254299
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nixpkgs-review` happy; binary manually tested, LGTM!

Result of `nixpkgs-review pr 286505` run on `x86_64-linux`

  2 packages built:

- tectonic
- tectonic-unwrapped

Result of `nixpkgs-review pr 286505` run on `x86_64-darwin`

  2 packages built:

- tectonic
- tectonic-unwrapped

> now is the opportunity to use `--add-flags` in the wrapper.

@doronbehar A subsequent PR #286615 is based on this one, which wraps tectonic with a locked web bundle to ensure reproducibility & compatibility with biber :tada:

Reviewed-by: bryango <bryango@users.noreply.github.com>
