From: "Zer0-" <Zer0-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest broken
Date: Sat, 09 Dec 2023 23:04:16 +0000
Message-ID: <271868.c1848774712@nixpkgs.nixlore.dev>
In-Reply-To: <271868@nixpkgs.nixlore.dev>
References: <271868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271868#issuecomment-1848774712
X-GitHub-Login: Zer0-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently using your overlay as a fix, so thank you. `configurator-pg` had [this PR](https://github.com/PostgREST/configurator-pg/pull/20#event-11183984408) merged recently that should fix it not building because the megaparsec version is too high. It looks like hackage already has configurator-pg version 0.2.9, so that should be good.

So I guess what we need is a PR against nixpkgs to bump postgrest to version to 11.2.2, but what's going on with `fuzzyset` and `hasql-pool`? Do those need patch fixes or just version bumps?
