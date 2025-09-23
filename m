From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spago-legacy: 0.21.0 -> 0.21.1, rename from spago
Date: Tue, 23 Sep 2025 13:15:29 +0000
Message-ID: <324944.c3323975581@nixpkgs.nixlore.dev>
In-Reply-To: <324944@nixpkgs.nixlore.dev>
References: <324944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324944#issuecomment-3323975581
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `passthru.tests` fail with [purescript/spago-legacy#4](https://github.com/purescript/spago-legacy/issues/4), but this is already the case on master.

Tests are resolved by applying https://github.com/Gabriella439/turtle/pull/459 on `turtle`. We can do that in a separate PR!
