From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Tue, 30 Jan 2024 09:26:35 +0000
Message-ID: <282358.c1916411354@nixpkgs.nixlore.dev>
In-Reply-To: <282358@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#issuecomment-1916411354
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you suggest @NickCao ?
Removing `ruff` from `pytest-example` seems weird to me.
Maybe, we can put the tests of `pydantic-settings` in its `passthru.tests` so that it breaks the dependency chain ?
