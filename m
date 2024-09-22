From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scales: run tests using pytestCheckHook
Date: Sun, 22 Sep 2024 14:48:45 +0000
Message-ID: <334466.r2320869991@nixpkgs.nixlore.dev>
In-Reply-To: <334466@nixpkgs.nixlore.dev>
References: <334466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334466#pullrequestreview-2320869991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only used as an optional dependency in one other package, and hasn’t seen a release in almost a decade. Perhaps we should just drop it and remove the optional dependency from `cassandra-driver`?

If not, this should be migrated to `pyproject` at least.
