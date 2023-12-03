From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.psycopg
Date: Sun, 03 Dec 2023 21:08:35 +0000
Message-ID: <271926.c1837601002@nixpkgs.nixlore.dev>
In-Reply-To: <271926@nixpkgs.nixlore.dev>
References: <271926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271926#issuecomment-1837601002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to 3.1.14 is already on the `python-updates` branch.

89b1e9d5084a7e216ba1d10811069f1c5308d735

Upstream is usually happy to receive reports/PRs that point out certain tests as racy/flaky, so thanks for reporting.
