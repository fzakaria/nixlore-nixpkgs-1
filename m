From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Mon, 27 May 2024 20:46:30 +0000
Message-ID: <315095.r2081443812@nixpkgs.nixlore.dev>
In-Reply-To: <315095@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#pullrequestreview-2081443812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add this test to `passthru.tests` on the `wal2json` extension? Maybe in a similar way how the tests in `generic.nix` are added, so that they are run with the correct version of postgresql. So when you build `postgresql_16.pkgs.wal2json.tests` - you only get those for v16.
