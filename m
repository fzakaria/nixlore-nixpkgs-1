From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Sun, 22 Sep 2024 00:33:52 +0000
Message-ID: <343595.r2319931712@nixpkgs.nixlore.dev>
In-Reply-To: <343595@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#pullrequestreview-2319931712
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a lot of tests for this (just 2) but for what it's worth `tests.trivial-builders.writeTextFile` seems to pass as is.

Feels like a no-brainer to me, lgtm.

Two suggestions from me, both non-blocking.
