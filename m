From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Wed, 14 May 2025 20:17:04 +0000
Message-ID: <406685.c2881451085@nixpkgs.nixlore.dev>
In-Reply-To: <406685@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#issuecomment-2881451085
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the docs related changes from this PR, and will handle that in a follow up PR instead.

The dropped changes have been rebased onto this PR and pushed [here](https://github.com/NixOS/nixpkgs/compare/31eef1e9520b0c4468362eca98296d040c9679e3...deb8ce43e5dbb6fb913f858e83357b0e401ba4eb), ready to open another PR once this is merged. If preferred, I can push them to this PR, but I agree it is better to review the refactor and the docs separately.

---

This PR is now a subset of what @jfly approved.

One tweak I've made in prep for a docs PR, is instead of moving doc-comments into the `with-config.nix` and `build-config.nix` files, I've combined them into a single `lib.nix` file. This will enable later using `nixdoc` to generate markdown docs from the function's RFC145 doc-comments.
