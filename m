From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Tue, 21 Jan 2025 10:14:21 +0000
Message-ID: <374977.r2564053287@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#pullrequestreview-2564053287
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've checked the build log: some packages fail because of timing issues in tests (those should be disabled in nixpkgs). Also I'm pretty sure you have a numpy version mismatch issue somewhere, maybe due to the change of `propagatedBuildInputs` to `dependencies` in shapely.
