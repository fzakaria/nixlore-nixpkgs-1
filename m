From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sun, 02 Jun 2024 01:38:16 +0000
Message-ID: <316394.c2143659298@nixpkgs.nixlore.dev>
In-Reply-To: <316394@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#issuecomment-2143659298
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disabled the tests for now (https://github.com/nix-community/nixd/issues/519)

This LGTM because regression tests are intended to be executed at CI, in development, and previously we almost always have some trouble with it in Nix sandbox, because actually some features are relied with nix itself. Some tests never pass after macOS updates, some tests only work with a `NIX_PATH`.
